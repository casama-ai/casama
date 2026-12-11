/// The Mac App Store build's auto_updater: the App Store updates the app, so every call does
/// nothing (the app never makes them there: `selfUpdating` is false). Keep the methods and types in
/// step with what lib/core/updater.dart and lib/core/app_update/app_update.dart use.
library;

class AutoUpdater {
  AutoUpdater._();

  static final AutoUpdater instance = AutoUpdater._();

  Future<void> setFeedURL(String feedUrl) async {}

  Future<void> checkForUpdates({bool? inBackground}) async {}

  Future<void> setScheduledCheckInterval(int interval) async {}

  void addListener(UpdaterListener listener) {}

  void removeListener(UpdaterListener listener) {}
}

final autoUpdater = AutoUpdater.instance;

class UpdaterError {
  const UpdaterError(this.message);
  final String? message;
}

class AppcastItem {
  const AppcastItem({this.versionString, this.displayVersionString});
  final String? versionString;
  final String? displayVersionString;
}

class Appcast {
  const Appcast(this.items);
  final List<AppcastItem> items;
}

mixin class UpdaterListener {
  void onUpdaterError(UpdaterError? error) {}
  void onUpdaterCheckingForUpdate(Appcast? appcast) {}
  void onUpdaterUpdateAvailable(AppcastItem? appcastItem) {}
  void onUpdaterUpdateNotAvailable(UpdaterError? error) {}
  void onUpdaterUpdateDownloaded(AppcastItem? appcastItem) {}
  void onUpdaterBeforeQuitForUpdate(AppcastItem? appcastItem) {}
}
