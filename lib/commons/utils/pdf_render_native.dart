import 'dart:async';
import 'package:flutter/services.dart';

class NativePdfRenderer {
  static const MethodChannel _channel =
      MethodChannel('com.emudhra.emSigner/pdf_render');

  /// Renders a single PDF page using native platform code
  static Future<Uint8List?> renderPdfPage({
    required String filePath,
    required int pageNumber,
    required int width,
    required int height,
  }) async {
    try {
      final Uint8List? imageBytes =
          await _channel.invokeMethod('renderPdfPage', {
        'filePath': filePath,
        'pageNumber': pageNumber,
        'width': width,
        'height': height,
      });
      return imageBytes;
    } catch (e) {
      print('Error rendering PDF page: $e');
      return null;
    }
  }

  /// Gets the page count and dimensions of a PDF file
  static Future<Map<String, dynamic>?> getPdfInfo(String filePath) async {
    try {
      final result = await _channel.invokeMethod('getPdfInfo', {
        'filePath': filePath,
      });

      // Convert the result to the right type
      if (result == null) {
        return null;
      }

      // Convert the raw result to a properly typed Map<String, dynamic>
      final Map<String, dynamic> info =
          Map<String, dynamic>.from(result as Map);

      // Also convert the pages list to the right type
      if (info.containsKey('pages') && info['pages'] is List) {
        final List<dynamic> rawPages = info['pages'] as List<dynamic>;
        final List<Map<String, dynamic>> typedPages = rawPages
            .map((page) => Map<String, dynamic>.from(page as Map))
            .toList();
        info['pages'] = typedPages;
      }

      // Convert metadata
      if (info.containsKey('metadata') && info['metadata'] is Map) {
        info['metadata'] = Map<String, dynamic>.from(info['metadata'] as Map);
      }

      return info;
    } catch (e) {
      print('Error getting PDF info: $e');
      return null;
    }
  }
}
