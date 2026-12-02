#!/usr/bin/env bash
# Starts the X server, accessibility bus and window manager, then computerd.
# computerd starts the Neko streamer only while someone is watching (D-054).
set -euo pipefail
export DISPLAY="${DISPLAY:-:1}"
mkdir -p "$HOME/.local/share/xorg"
/usr/lib/xorg/Xorg "$DISPLAY" -config /etc/casama/xorg.conf -logfile /tmp/xorg.log -noreset -nolisten tcp &
XORG_PID=$!
for _ in $(seq 1 100); do
  xdpyinfo >/dev/null 2>&1 && break
  kill -0 "$XORG_PID" 2>/dev/null || break
  sleep 0.1
done
eval "$(dbus-launch --sh-syntax)"
export NO_AT_BRIDGE=0 GTK_MODULES=gail:atk-bridge
/usr/libexec/at-spi-bus-launcher --launch-immediately >/dev/null 2>&1 &
# A plain background and a taskbar, so an empty desktop doesn't look like a dead screen.
xsetroot -solid '#1d2342' || true
# Then the wallpaper with its "Ready" hint, scaled to fill the screen, in the background so it never
# delays computerd (about 5 s under gVisor). `display` exits non-zero after setting it.
if [ -r /usr/share/casama/wallpaper.png ]; then
  (size=$(xdpyinfo | awk '/dimensions:/{print $2}')
   convert /usr/share/casama/wallpaper.png -background '#1d2342' -resize "${size:-1280x800}^" -gravity center \
     -extent "${size:-1280x800}" png:- | display -window root - || true) >/dev/null 2>&1 &
fi
openbox >/dev/null 2>&1 &
tint2 >/dev/null 2>&1 &
# The desktop's browser can't send the egress proxy's credentials, so it goes through a local relay
# that adds them (no "proxy requires a username and password" dialog). Restarted if it ever exits.
if [ -n "${AGENT_BROWSER_PROXY_USERNAME:-}" ]; then
  (while true; do node /usr/local/lib/casama/proxy-relay.mjs >/dev/null 2>&1; sleep 1; done) &
fi
# Warm Chrome's shared libraries & fontconfig cache asynchronously so the first browse/takeover is fast (FAST-CLOUD-SANDBOX-PLAN).
if [ -x /usr/local/bin/chrome ]; then
  (sleep 1; /usr/local/bin/chrome --version >/dev/null 2>&1 || true) &
fi
exec computerd
