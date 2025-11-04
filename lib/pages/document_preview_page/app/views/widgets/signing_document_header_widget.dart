import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draft_envelope.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/edit_envelope_button_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart'; // Import your Doc Initiation Page Provider
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SigningDocumentHeaderWidget extends ConsumerWidget {
  final GlobalKey buttonKey;

  const SigningDocumentHeaderWidget({
    super.key,
    required this.buttonKey,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final documentPreviewState = ref.watch(documentPreviewPageProvider);
    final viewModel = ref.read(documentPreviewPageProvider.notifier);

    return Container(
      margin: const EdgeInsets.only(right: 16.0),
      height: 64.0,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              if (globalEnvelopeState.envelope.documents != null &&
                  globalEnvelopeState.envelope.documents!.isNotEmpty &&
                  globalEnvelopeState.envelope.participants != null &&
                  globalEnvelopeState.envelope.participants!.isNotEmpty) {
                print('Opening save to draft envelope from header');

                openCustomBottomSheet(
                  context: context,
                  child: const DraftEnvelope(),
                );
              } else {
                context.pop();
                ref.read(pdfViewerProvider.notifier).updateCurrentDocument(0);
                viewModel.updateCurrentParticipant(0);
              }
            },
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
          ),
          Expanded(
            child: H3Medium(text: globalEnvelopeState.envelope.name ?? ''),
          ),
          EditEnvelopeButtonWidget(
            buttonKey: buttonKey,
            onTap: () {
              ref.read(docInitiationPageProvider.notifier).resetToFirstStep();
              context.pushReplacementNamed('DocInitPage');
            },
          ),
        ],
      ),
    );
  }
}
