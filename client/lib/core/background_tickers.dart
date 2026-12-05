import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'idle_frame_watch.dart';
import 'screen_awake.dart';

/// Whether the desktop window is on screen, as the Mac says over `casama/window`
/// (`WindowVisibilityBridge` in macos/Runner/MainFlutterWindow.swift). Flutter's lifecycle can't
/// tell: File > Close Window only orders the window out and leaves Casama the active app, and the
/// notch and the menu bar item keep the app "visible", so the engine stays `resumed` while nobody
/// sees the window (build 128 R1: 44–52% CPU with the window closed). Minimised, ordered out or
/// fully covered all read false. Other platforms leave it true.
final desktopWindowShown = ValueNotifier<bool>(true);

/// Mutes every animation (spinners, typing dots, Lottie bots, shimmer) while a desktop window
/// isn't in front or isn't on screen (D-615, build 128 R1). An endless animation asks for a frame
/// on every vsync, and a covered Mac window reports `inactive`, not `hidden`, so frames kept
/// running: the customer measured 61–67% CPU with Casama hidden and every bot idle (build 108).
/// Live video is a texture and keeps playing; text that arrives still shows.
class BackgroundTickers extends StatefulWidget {
  const BackgroundTickers({
    super.key,
    required this.child,
    this.desktop,
    this.keepRunningInDebug,
    this.isActive,
  });

  final Widget child;

  /// Whether this is a desktop app; worked out from the platform when null (tests set it).
  final bool? desktop;

  /// Keeps animations running while unfocused in real debug builds so side-by-side dev windows
  /// don't look frozen; release/profile builds still mute unfocused windows (D-615).
  final bool? keepRunningInDebug;

  /// Returns true while a bot or other live activity is intentionally animating without user input,
  /// so debug [IdleFrameWatch] doesn't report active working animations as idle leaks.
  final bool Function()? isActive;

  static bool get _isDesktop =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux);

  static bool get _debugApp => kDebugMode && WidgetsBinding.instance is WidgetsFlutterBinding;

  /// The Mac's window channel; public for tests.
  static const windowChannel = MethodChannel('casama/window');

  @override
  State<BackgroundTickers> createState() => _BackgroundTickersState();
}

class _BackgroundTickersState extends State<BackgroundTickers> {
  late final AppLifecycleListener _life;
  bool _front = true;
  bool _listensToWindow = false;
  IdleFrameWatch? _watch;

  @override
  void initState() {
    super.initState();
    final now = WidgetsBinding.instance.lifecycleState;
    _front = now == null || now == AppLifecycleState.resumed;
    _life = AppLifecycleListener(onStateChange: _changed);
    desktopWindowShown.addListener(_windowChanged);
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux)) {
      _listensToWindow = true;
      BackgroundTickers.windowChannel.setMethodCallHandler(_onWindowCall);
      BackgroundTickers.windowChannel.invokeMethod<bool>('visible').then((v) {
        if (v != null) desktopWindowShown.value = v;
      }, onError: (Object _) {});
      // A click or a key in the window means it is on screen, whatever was said last.
      GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
    }
    // Debug builds only: says in the log when something keeps asking for frames while idle.
    if (kDebugMode && WidgetsBinding.instance is WidgetsFlutterBinding) {
      _watch = IdleFrameWatch(
        isActive: () => ScreenAwake.on || (widget.isActive?.call() ?? false),
      )..start();
    }
  }

  Future<Object?> _onWindowCall(MethodCall call) async {
    if (call.method == 'visibility') desktopWindowShown.value = call.arguments == true;
    return null;
  }

  void _onPointer(PointerEvent e) {
    if (e is PointerDownEvent && !desktopWindowShown.value) desktopWindowShown.value = true;
  }

  void _changed(AppLifecycleState s) {
    final front = s == AppLifecycleState.resumed;
    if (front != _front && mounted) setState(() => _front = front);
  }

  void _windowChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _life.dispose();
    _watch?.stop();
    desktopWindowShown.removeListener(_windowChanged);
    if (_listensToWindow) {
      BackgroundTickers.windowChannel.setMethodCallHandler(null);
      GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final desktop = widget.desktop ?? BackgroundTickers._isDesktop;
    final debugExempt = widget.keepRunningInDebug ?? BackgroundTickers._debugApp;
    return TickerMode(
      enabled: !desktop || debugExempt || (_front && desktopWindowShown.value),
      child: widget.child,
    );
  }
}
