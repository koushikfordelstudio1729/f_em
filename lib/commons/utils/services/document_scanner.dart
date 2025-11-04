import 'dart:io';
import 'package:em_signer_flutter/commons/utils/file_size_utils.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';

import 'package:path/path.dart' as path;

class ScannerService {
  final NotificationService _notificationService;

  ScannerService(this._notificationService);

  Future<List<File>?> scanDocuments(BuildContext context,
      {double maxSizeMB = FileUtils.maxSizeInMB}) async {
    bool isLoading = true;

    try {
      // Show loading message
      _notificationService.showDownloadingSnackBar('Initializing scanner...');

      final result = await FlutterDocScanner().getScanDocuments();

      isLoading = false;

      if (result == null || result is! List || result.isEmpty) {
        _notificationService.showInfoSnackBar('No documents were scanned.');
        return null;
      }

      List<File> scannedFiles = [];
      List<String> oversizedFiles = [];
      final int maxSizeBytes = FileUtils.mbToBytes(maxSizeMB);

      for (var item in result) {
        File file;
        if (item is File) {
          file = item;
        } else if (item is String) {
          file = File(item);
        } else {
          continue;
        }

        if (await file.exists()) {
          // Check file size using FileUtils
          if (FileUtils.isFileSizeValidForFile(file, maxMB: maxSizeMB)) {
            scannedFiles.add(file);
          } else {
            oversizedFiles.add(path.basename(file.path));
          }
        }
      }

      // Show warning if some files exceeded the size limit
      if (oversizedFiles.isNotEmpty) {
        final fileList = oversizedFiles.map((f) => '• $f').join('\n');
        _notificationService.showWarningSnackBar(
          'The following files exceed the maximum size of $maxSizeMB MB:\n$fileList',
          duration: const Duration(seconds: 5),
        );
      }

      return scannedFiles;
    } on PlatformException catch (e) {
      if (isLoading) {
        // Clear the loading message if it's showing
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      }
      _notificationService.showErrorSnackBar('Scanner error: ${e.message}');
      return null;
    } catch (e, stackTrace) {
      if (isLoading) {
        // Clear the loading message if it's showing
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      }
      _notificationService.showErrorSnackBar('Error scanning document: $e');
      print('[ScannerService] Error: $e');
      print('[ScannerService] Stack trace: $stackTrace');
      return null;
    }
  }
}
