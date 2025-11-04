import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/views/pdf_viewer_from_base64_new.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DocumentPreviewPdf extends ConsumerWidget {
  final TransformationController transformationController;
  final ValueNotifier<bool> scrollEnabled; 

  const DocumentPreviewPdf({
    super.key,
    required this.transformationController,
    required this.scrollEnabled,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(documentPreviewPageProvider);
    final previewViewModel = ref.read(documentPreviewPageProvider.notifier);
    final globalEnvelope = ref.watch(globalEnvelopeProvider);

    return LayoutBuilder(builder: (context, constraints) {
      return PdfViewerFromBase64New(
        base64Strings: globalEnvelope.envelope.documents
                ?.map((doc) => doc.fileData)
                .toList() ??
            [],
        draggableWidgets: previewViewModel.buildDraggableWidgets(
          transformationController: transformationController,
          scrollEnabled: scrollEnabled,
          ref: ref,
        ),
        onBackgroundTap: () {
          previewViewModel.deselectElement();
        },
        scrollEnabled: scrollEnabled,
        onPageSizesAvailable: globalEnvelope.isDraft
            ? (containerWidth, pdfPages) {
                previewViewModel.rescaleControlsToActualSize(
                  containerWidth,
                  pdfPages,
                );
              }
            : null,
      );
    });
  }
}
