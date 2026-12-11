/// Off the web there is no browser tab to hand off from; the caller opens the address another way.
bool openAppOrStore({
  required String appUrl,
  required String storeUrl,
  Duration wait = const Duration(milliseconds: 2500),
}) => false;
