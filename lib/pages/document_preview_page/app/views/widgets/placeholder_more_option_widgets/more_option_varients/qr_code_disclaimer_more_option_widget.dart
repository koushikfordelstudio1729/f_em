import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/font_setting_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class QrDisclaimerMoreOptionsWidget extends ConsumerWidget {
  const QrDisclaimerMoreOptionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);
    final selectedElement = state.selectedElement;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H3Medium(text: AppLocalizations.of(context)?.more_options ?? 'More options'),
                const SizedBox(height: 20),
                FontSettingsWidget(
                  element:
                      selectedElement!, // Pass the selected element directly
                ),
              ],
            ),
          ),
        ),
        MoreOptionFooter(
          onApply: () {
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }

  TextAlign _getTextAlign(AlignmentType? alignment) {
    switch (alignment) {
      case AlignmentType.left:
        return TextAlign.left;
      case AlignmentType.center:
        return TextAlign.center;
      case AlignmentType.right:
        return TextAlign.right;
      default:
        return TextAlign.left;
    }
  }

  AlignmentType _convertTextAlignToAlignmentType(TextAlign align) {
    switch (align) {
      case TextAlign.left:
        return AlignmentType.left;
      case TextAlign.center:
        return AlignmentType.center;
      case TextAlign.right:
        return AlignmentType.right;
      default:
        return AlignmentType.left;
    }
  }
}
