import "package:url_launcher/url_launcher.dart";

class URLLauncherHelper {
  Future<bool> canLaunchUri(Uri url) async {
    return canLaunchUrl(url);
  }

  Future<bool> launchUri(Uri url,
      {LaunchMode mode = LaunchMode.platformDefault}) async {
    return launchUrl(url, mode: mode);
  }
}
