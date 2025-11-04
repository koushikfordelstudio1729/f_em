import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../commons/constants/app_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ValidationreportWidget extends StatefulWidget {
  final String response;

  const ValidationreportWidget({required this.response});

  @override
  _ValidationrepotWidgetState createState() => _ValidationrepotWidgetState();
}

class _ValidationrepotWidgetState extends State<ValidationreportWidget> {
  String? _localFilePath;
  bool _isLoading = true;
  late PDFViewController _controller;
  @override
  void initState() {
    super.initState();
    _loadPdf();
  }

  File convertFilePathToFile(String filePath) {
    File file = File(filePath);
    return file;
  }

  Future<void> _loadPdf() async {
    try {
      // Remove data URL prefix if present
      final base64Content = widget.response;

      // Decode base64 string
      final bytes = base64Decode(base64Content!);

      // Get temporary directory
      final directory = await getTemporaryDirectory();

      // Generate a unique filename
      final filename = 'document_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final file = File('${directory.path}/$filename');

      // Write bytes to file
      await file.writeAsBytes(bytes);

      setState(() {
        _localFilePath = file.path;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading PDF: $e');
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog();
    }
  }

  void _showErrorDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: const Text('Could not load PDF'),
        actions: [],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFFE0EFFF),
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        color: Colors.transparent,
                        padding: const EdgeInsets.only(right: 16),
                        child: SvgPicture.asset(
                          AppIcons.leftArrowIcon,
                          width: 24,
                          height: 24,
                        ),
                      ),
                    ),
                    H3Medium(
                        text: AppLocalizations.of(context)!.validation_report ??
                            'Validation Report'),
                  ],
                ),
              ),
            ),
            _isLoading
                ? const Center(child: BackdropLoader())
                : _localFilePath != null
                    ? Expanded(
                        child: PDFView(
                        filePath: _localFilePath,
                        autoSpacing: true,
                        pageSnap: false,
                        enableSwipe: true,
                        swipeHorizontal: true,
                        onError: (error) {
                          print(error);
                        },
                        onPageError: (page, error) {
                          print('$page: ${error.toString()}');
                        },
                        onViewCreated: (PDFViewController vc) {
                          _controller = vc;
                        },
                      ))
                    : Center(
                        child: Text(
                            AppLocalizations.of(context)!.failed_to_load_pdf ??
                                'Failed to load pdf'),
                      ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Clean up the temporary file
    if (_localFilePath != null) {
      File(_localFilePath!).deleteSync();
    }
    super.dispose();
  }
}
