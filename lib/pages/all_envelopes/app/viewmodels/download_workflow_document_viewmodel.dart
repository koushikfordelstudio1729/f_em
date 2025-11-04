import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/download_workflow_documents_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/download_workflow_documents_usecase.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DownloadWorkflowDocumentViewmodel
    extends StateNotifier<DownloadWorkflowDocumentsState> {
  final DownloadWorkflowDocumentsUsecase _downloadWorkflowDocumentsUsecase;
  final int workFlowId;
  final String documentName;
  DownloadWorkflowDocumentViewmodel(this._downloadWorkflowDocumentsUsecase,
      this.workFlowId, this.documentName)
      : super(DownloadWorkflowDocumentsState()) {
    initialzeDownload(workFlowId);
  }

  Future<void> initialzeDownload(int workFlowId) async {
    state = state.copyWith(isLoading: true);
    final response = await _downloadWorkflowDocumentsUsecase.call(workFlowId);
    if (response.isNotEmpty) {
      state = state.copyWith(
          base64Data: response[0].base64Pdf ?? '',
          isResponeRecieved: true,
          documentName: response[0].documentName,
          documentId: int.parse(response[0].documentId ?? '0'),
          workflowDocuments: response);
    } else {
      state = state.copyWith(isLoading: false);
    }
  }

  void updateListner() {
    state = state.copyWith(isResponeRecieved: false);
  }

  Future<void> callDownload(BuildContext context, String base64Pdf) async {
    state = state.copyWith(isLoading: true, isResponeRecieved: false);
    final workFlowDoc = state.workflowDocuments;
    workFlowDoc!
        .map((e) async => {
              await downloadBase64Pdf(
                  context: context,
                  base64String: e.base64Pdf ?? '',
                  fileName: e.documentName)
            })
        .toList();

    state = state.copyWith(isLoading: false, isResponeRecieved: false);
  }

  Future<void> downloadBase64Pdf(
      {required BuildContext context,
      required String base64String,
      String? fileName}) async {
    // Check and request permissions
    if (!await _requestPermission(context)) {
      _showPermanentDenialDialog(context);
    }
    try {
      // Remove data URL prefix if present
      final base64Data = base64String.contains(',')
          ? base64String.split(',').last
          : base64String;

      // Decode base64 string
      final bytes = base64Decode(base64Data);
      String dirName = generateDocumentName(documentName);

      // Determine download directory
      Directory? directory;
      if (Platform.isAndroid) {
        final parentDirectory =
            Directory('/storage/emulated/0/Download/eMsigner');

        // Ensure the parent folder exists
        if (!await parentDirectory.exists()) {
          await parentDirectory.create(recursive: true);
          print('eMsigner folder created');
        }

        //   directory = Directory('/storage/emulated/0/Download/eMsigner/$dirName');
        directory = Directory('${parentDirectory.path}/$dirName');

        // Check if the subfolder exists, and create it if it doesn't
        if (!await directory.exists()) {
          await directory.create(recursive: true);
          // print('Subfolder $subfolderName created inside eMsigner');
        }
      } else if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      }

      if (directory == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(AppLocalizations.of(context)
                      ?.could_not_find_download_directory ??
                  'Could not find download directory')),
        );
        return;
      }

      // Generate filename
      //  fileName ??=state.documentName;

      // Create file path
      final filePath = '${directory.path}/$fileName';
      state = state.copyWith(filePath: filePath);
      // Write bytes to file
      final file = File(filePath);
      await file.writeAsBytes(bytes);

      // Show success message
    } catch (e) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error downloading PDF: $e')),
      );
    }
  }

  Future<void> _showPermanentDenialDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Permission Denied'),
          content: const Text(
              'Storage permission is permanently denied. Please enable it in app settings.'),
          actions: <Widget>[
            TextButton(
              child: const Text('Open Settings'),
              onPressed: () {
                openAppSettings();
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<bool> _requestPermission(BuildContext context) async {
    // For Android, use different approach based on SDK version
    if (Platform.isAndroid) {
      final deviceInfo = await DeviceInfoPlugin().androidInfo;

      // Android 13 (SDK 33) and above uses a different permission model
      if (deviceInfo.version.sdkInt >= 33) {
        // Request media permissions for Android 13+
        bool result = await Permission.photos.request().isGranted ||
            await Permission.storage.request().isGranted;
        return result;
      } else {
        // For older Android versions
        PermissionStatus status = await Permission.storage.request();

        if (status.isDenied) {
          status = await Permission.storage.request();
        }

        // Check if permanently denied
        if (status.isPermanentlyDenied) {
          await _showPermanentDenialDialog(context);
          return false;
        }

        return status.isGranted;
      }
    }

    // For other platforms, return true
    return true;
  }

  String generateDocumentName(String prefix) {
    // Get the current date and time
    final now = DateTime.now();

    // Format the date and time as dd_MM_yyyy_HH_mm_ss
    final formattedDate = DateFormat('dd_MM_yyyy_HH_mm_ss').format(now);

    // Combine the prefix and formatted date
    return '${prefix}_$formattedDate';
  }

  Future<void> openFile(String filePath) async {
    state = state.copyWith(isLoading: true);

    await OpenFile.open(filePath);

    state = state.copyWith(isLoading: false);
  }

  Future<void> createSubfolder(String subfolderName) async {
    // Request permission to access storage
    final status = await Permission.storage.request();
    if (!status.isGranted) {
      print('Storage permission denied');
      return;
    }

    // Define the parent folder path
    final parentDirectory = Directory('/storage/emulated/0/Download/eMsigner');

    // Ensure the parent folder exists
    if (!await parentDirectory.exists()) {
      await parentDirectory.create(recursive: true);
      print('eMsigner folder created');
    }

    // Define the subfolder path
    final subfolder = Directory('${parentDirectory.path}/$subfolderName');

    // Check if the subfolder exists, and create it if it doesn't
    if (!await subfolder.exists()) {
      await subfolder.create(recursive: true);
      print('Subfolder $subfolderName created inside eMsigner');
    } else {
      print('Subfolder $subfolderName already exists');
    }
  }

  Future<String?> getLatestPdfFile(String filePath) async {
    // Get the path to the downloads directory
    Directory? directory;
    if (Platform.isAndroid) {
      directory = Directory(filePath);

      // Fallback if Download folder doesn't exist
      if (!await directory.exists()) {
        directory = await getExternalStorageDirectory();
      }
    } else if (Platform.isIOS) {
      directory = await getApplicationDocumentsDirectory();
    }
    if (directory == null) return null;

    // Get all files in the downloads directory
    final files = directory.listSync();
    DateTime? latestTime;
    String? latestPdfPath;

    for (var file in files) {
      if (file is File && file.path.endsWith('.pdf')) {
        final fileModifiedTime = file.lastModifiedSync();
        if (latestTime == null || fileModifiedTime.isAfter(latestTime)) {
          latestTime = fileModifiedTime;
          latestPdfPath = file.path;
        }
      }
    }

    return latestPdfPath;
  }
}
