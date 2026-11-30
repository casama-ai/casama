# flutter_webrtc 1.6.3 (patched)

`flutter_webrtc` 1.6.3 from pub.dev (MIT, see LICENSE), without `example/`, `test/` and
`Documentation/`, with one change in `common/cpp/src/flutter_webrtc_base.cc` (Windows and Linux):
`ParseRTCConfiguration` reads `tcpCandidatePolicy` and `candidateNetworkPolicy` from the Dart
configuration, as the Android and Apple code already does.

Why: libwebrtc's port allocator opens a listening TCP socket on every network for each peer
connection (passive TCP host candidates), even with `iceTransportPolicy: 'relay'`, which only
filters the candidates it signals. On Windows that listen raises the Firewall prompt "allow Casama
on public and private networks?", and Cancel leaves inbound Block rules (the customer's build 128
report, N-W2). Live view only ever uses our TURN relay, so `lib/core/live.dart` asks for
`tcpCandidatePolicy: 'disabled'`, which upstream ignored on Windows.

To update: copy the new version over this folder (minus the three folders above), re-apply the
block marked "Casama patch" in `flutter_webrtc_base.cc`, and bump `version` notes here. Drop the
override in `client/pubspec.yaml` once upstream reads `tcpCandidatePolicy` on Windows.
