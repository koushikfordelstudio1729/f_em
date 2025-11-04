import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class Base64Converter {
  // Convert base64 to Uint8List
  static Uint8List getBytes(String base64String) {
    try {
      // Remove whitespace and potential data URI prefix
      final cleanBase64 = base64String
          .replaceAll(RegExp(r'\s+'), '')
          .replaceAll(RegExp(r'^data:.*?;base64,'), '');

      return base64Decode(cleanBase64);
    } catch (e) {
      throw Exception('Invalid base64 string: ${e.toString()}');
    }
  }

  // Detect file type from base64 header
  static String detectMimeType(String base64String) {
    try {
      final bytes = getBytes(base64String);

      if (bytes.isEmpty) {
        return 'application/octet-stream';
      }

      // Create a fixed-length view of the bytes for safer access
      final ByteData byteData = ByteData.view(bytes.buffer);

      // More robust signature checking
      if (bytes.length >= 4) {
        // JPEG signature
        if (bytes[0] == 0xFF && bytes[1] == 0xD8 && bytes[2] == 0xFF) {
          return 'image/jpeg';
        }

        // PNG signature (89 50 4E 47 0D 0A 1A 0A)
        if (bytes.length >= 8 &&
            byteData.getUint32(0) == 0x89504E47 &&
            byteData.getUint32(4) == 0x0D0A1A0A) {
          return 'image/png';
        }

        // GIF signature ('GIF87a' or 'GIF89a')
        if (bytes.length >= 6 &&
            bytes[0] == 0x47 &&
            bytes[1] == 0x49 &&
            bytes[2] == 0x46 &&
            bytes[3] == 0x38 &&
            (bytes[4] == 0x37 || bytes[4] == 0x39) &&
            bytes[5] == 0x61) {
          return 'image/gif';
        }
      }

      // Office documents checking with better bounds checking
      if (bytes.length > 50) {
        try {
          final signatureString = utf8.decode(bytes.sublist(0, 50));

          if (signatureString.contains('word/')) {
            return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
          }

          if (signatureString.contains('xl/')) {
            return 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
          }

          if (signatureString.contains('Workbook')) {
            return 'application/vnd.ms-excel';
          }
        } catch (e) {
          // If UTF-8 decoding fails, continue with binary checks
        }

        // Check for old format Office documents
        if (bytes.length >= 4 && byteData.getUint32(0) == 0xD0CF11E0) {
          return 'application/msword';
        }
      }

      return 'application/octet-stream';
    } catch (e) {
      print('Error detecting MIME type: $e');
      return 'application/octet-stream';
    }
  }

  // File extension getter remains the same
  static String getExtensionFromMime(String mimeType) {
    switch (mimeType) {
      case 'image/jpeg':
        return 'jpg';
      case 'image/png':
        return 'png';
      case 'image/gif':
        return 'gif';
      case 'application/msword':
        return 'doc';
      case 'application/vnd.openxmlformats-officedocument.wordprocessingml.document':
        return 'docx';
      case 'application/vnd.ms-excel':
        return 'xls';
      case 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet':
        return 'xlsx';
      default:
        return 'bin';
    }
  }

  // Improved temporary file saving with cleanup
  static Future<String> saveTemporaryFile(List<dynamic> params) async {
    final String base64String = params[0];
    final String extension = params[1];
    Directory? tempDir;
    File? file;

    try {
      final bytes = getBytes(base64String);
      tempDir = await getTemporaryDirectory();

      // Create a unique filename
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final random = Random().nextInt(10000);
      final filename = 'temp_file_${timestamp}_$random.$extension';

      file = File('${tempDir.path}/$filename');
      await file.writeAsBytes(bytes);

      return file.path;
    } catch (e) {
      // Clean up if something goes wrong
      if (file != null && await file.exists()) {
        try {
          await file.delete();
        } catch (e) {
          print('Error cleaning up temporary file: $e');
        }
      }
      throw Exception('Failed to save file: $e');
    }
  }

  // Improved base64 validation
  static bool isValidBase64(String str) {
    if (str.isEmpty) return false;

    try {
      final cleanStr = str
          .replaceAll(RegExp(r'\s+'), '')
          .replaceAll(RegExp(r'^data:.*?;base64,'), '');

      if (cleanStr.length % 4 != 0) return false;
      if (!RegExp(r'^[A-Za-z0-9+/]*={0,2}$').hasMatch(cleanStr)) return false;

      base64Decode(cleanStr);
      return true;
    } catch (e) {
      return false;
    }
  }
}
