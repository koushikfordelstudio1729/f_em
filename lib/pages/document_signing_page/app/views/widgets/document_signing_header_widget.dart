import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class DocumentSigningHeaderWidget extends ConsumerWidget {
  const DocumentSigningHeaderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final documentSigningPageState = ref.watch(documentSigningPageProvider);

    return Container(
      margin: const EdgeInsets.only(right: 16.0),
      height: 64.0,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.all(16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
            onTap: () {
              ref.read(pdfViewerProvider.notifier).updateCurrentDocument(0);
              context.pop();
            },
          ),
          Expanded(
            child: H3Medium(
                text: documentSigningPageState.envelope.envelopeName ?? ''),
          ),
        ],
      ),
    );
  }
}
