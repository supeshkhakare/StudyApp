import 'package:url_launcher/url_launcher.dart';

class UrlLauncherUtil {
  static Future<void> launchYouTubeVideo(String? url) async {
    if (url == null || url.isEmpty) {
      print('[DEBUG] Launch failed: URL is null or empty');
      return;
    }

    final Uri uri = Uri.parse(url);
    
    try {
      // Try launching in an external application (YouTube app) first
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched) {
        print('[DEBUG] Could not launch in external app, trying browser fallback');
        // Fallback to browser if app launch fails
        await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
        );
      }
    } catch (e) {
      print('[DEBUG] Error launching URL: $e');
      // If everything fails, try one last time with platform default
      try {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      } catch (e2) {
        print('[DEBUG] Final fallback failed: $e2');
      }
    }
  }
}
