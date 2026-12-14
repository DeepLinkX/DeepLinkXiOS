import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

/// Launches URLs using the iOS system handler.
class LauncherUtilIOS extends LauncherUtilPlatform {
  /// Registers this class as the default instance of [LauncherUtilIOS].
  static void registerWith() {
    LauncherUtilPlatform.instance = LauncherUtilIOS();
  }

  @override
  Future<bool> launchUrl(Uri uri) async =>
      url_launcher.launchUrl(uri, mode: url_launcher.LaunchMode.externalApplication);

  @override
  Future<bool> launchNativeUrl(Uri uri, {String? packageName}) async =>
      url_launcher.launchUrl(uri, mode: url_launcher.LaunchMode.externalNonBrowserApplication);

  @override
  Future<bool> launchAppByScheme(String scheme) async =>
      url_launcher.launchUrl(Uri.parse('$scheme://'), mode: url_launcher.LaunchMode.externalApplication);

  @override
  Future<bool> isAppInstalledByScheme(String scheme) async => url_launcher.canLaunchUrl(Uri.parse('$scheme://'));

  @override
  Future<bool> isAppInstalledByPackageName(String packageName) async {
    throw UnimplementedError('isAppInstalledByPackageName() not implemented on this platform.');
  }

  @override
  Future<bool> launchAppByPackageName(String packageName) async {
    throw UnimplementedError('launchAppByPackageName() not implemented on this platform.');
  }

  @override
  Future<void> launchIntent(AndroidIntentOption options) async {
    throw UnimplementedError('launchIntent() not implemented on this platform.');
  }
}
