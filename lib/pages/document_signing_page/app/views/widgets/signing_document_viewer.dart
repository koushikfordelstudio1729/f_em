import 'package:em_signer_flutter/commons/components/pdf_viewer/app/views/pdf_viewer_from_base64_new.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SigningDocumentViewer extends ConsumerWidget {
  final TransformationController transformationController;
  final ValueNotifier<bool> scrollEnabled;

  const SigningDocumentViewer({
    super.key,
    required this.transformationController,
    required this.scrollEnabled,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(documentSigningPageProvider);
    final viewModel = ref.read(documentSigningPageProvider.notifier);

    return LayoutBuilder(builder: (context, constraints) {
      return PdfViewerFromBase64New(
        base64Strings: state.envelope.documents
            .map((doc) =>
                doc.isAttachment == false ? doc.base64FileData ?? '' : '')
            .toList(),
        draggableWidgets:
            ref.read(documentSigningPageProvider.notifier).buildControls(
                  transformationController: transformationController,
                  scrollEnabled: scrollEnabled,
                  ref: ref,
                ),
        scrollEnabled: scrollEnabled,
        onPageSizesAvailable: (containerWidth, pdfPages) {
          viewModel.rescaleControlsToActualSize(containerWidth, pdfPages);
        },
      );
    });
  }
}
