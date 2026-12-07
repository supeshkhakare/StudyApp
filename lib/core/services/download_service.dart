import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

class DownloadService {
  final Dio _dio = Dio();

  /// Downloads a file from [url] and saves it with [fileName].
  /// [onProgress] callback provides download progress from 0.0 to 1.0.
  Future<String?> downloadFile({
    required String url,
    required String fileName,
    Function(double)? onProgress,
  }) async {
    if (kIsWeb) {
      // On web, we just open the URL in a new tab for PDF viewing/downloading
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
        return 'web_triggered';
      }
      return null;
    }

    try {
      // 1. Check/Request Permissions (Mobile Only)
      if (defaultTargetPlatform == TargetPlatform.android) {
        if (await Permission.storage.request().isGranted || 
            await Permission.manageExternalStorage.request().isGranted ||
            true) { 
          // Proceed
        } else {
          print('[DownloadService] Storage permission denied');
          return null;
        }
      }

      // 2. Get save path
      final directory = defaultTargetPlatform == TargetPlatform.android
          ? await getExternalStorageDirectory()
          : await getApplicationDocumentsDirectory();
      
      if (directory == null) return null;

      final String savePath = '${directory.path}/$fileName';
      
      // 3. Start Download
      await _dio.download(
        url,
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final progress = received / total;
            if (onProgress != null) {
              onProgress(progress);
            }
          }
        },
      );

      return savePath;
    } catch (e) {
      print('[DownloadService] Error: $e');
      return null;
    }
  }

  /// Opens the file at [filePath] using the device's default app.
  Future<void> openFile(String filePath) async {
    if (kIsWeb) return; // Handled by downloadFile on web

    final result = await OpenFilex.open(filePath);
    if (result.type != ResultType.done) {
      print('[DownloadService] Could not open file: ${result.message}');
    }
  }
}
