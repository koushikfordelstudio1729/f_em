import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/base64_convert.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';

class Base64Viewer extends StatelessWidget {
  final String base64String;
  final double? width;
  final double? height;

  const Base64Viewer({
    Key? key,
    required this.base64String,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _buildContentWidget(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        return snapshot.data ?? const Center(child: Text('No content'));
      },
    );
  }

  Future<Widget> _buildContentWidget() async {
    try {
      // Validate base64 string first
      if (!Base64Converter.isValidBase64(base64String)) {
        throw Exception('Invalid base64 string provided');
      }

      final mimeType =
          await compute(Base64Converter.detectMimeType, base64String);

      if (mimeType.startsWith('image/')) {
        final bytes = await compute(Base64Converter.getBytes, base64String);
        return Image.memory(
          bytes,
          width: width,
          height: height,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            print('Image error: $error\n$stackTrace');
            return Center(child: Text('Error loading image: $error'));
          },
        );
      } else {
        final extension = Base64Converter.getExtensionFromMime(mimeType);
        final filePath = await compute(
            Base64Converter.saveTemporaryFile, [base64String, extension]);

        return _FilePreviewWidget(
          filePath: filePath,
          mimeType: mimeType,
        );
      }
    } catch (e, stackTrace) {
      print('Error in _buildContentWidget: $e\n$stackTrace');
      return Center(child: Text('Error: ${e.toString()}'));
    }
  }
}

class _FilePreviewWidget extends StatelessWidget {
  final String filePath;
  final String mimeType;

  const _FilePreviewWidget({
    Key? key,
    required this.filePath,
    required this.mimeType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final fileName = filePath.split('/').last;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getIconForMimeType(mimeType),
              size: 48,
              color: Colors.blue,
            ),
            const SizedBox(height: 8),
            Text(
              fileName,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => OpenFile.open(filePath),
              icon: const Icon(Icons.open_in_new),
              label: const Text('Open File'),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForMimeType(String mimeType) {
    if (mimeType.startsWith('image/')) {
      return Icons.image;
    } else if (mimeType.contains('word')) {
      return Icons.description;
    } else if (mimeType.contains('excel') || mimeType.contains('spreadsheet')) {
      return Icons.table_chart;
    } else {
      return Icons.insert_drive_file;
    }
  }
}
