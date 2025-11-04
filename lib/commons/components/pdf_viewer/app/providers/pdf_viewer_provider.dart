import 'package:em_signer_flutter/commons/components/pdf_viewer/app/viewModels/pdf_viewer_state.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/viewModels/pdf_viewer_viewModel.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final pdfViewerProvider =
    StateNotifierProvider<PdfViewerNotifier, PdfViewerState>((ref) {
  return PdfViewerNotifier();
})
      ..registerProvider();
