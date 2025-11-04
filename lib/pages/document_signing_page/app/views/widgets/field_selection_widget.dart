import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/field_selection_arrows.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FieldSelectionWidget extends ConsumerWidget {
  final GlobalKey arrowFieldKey;
  const FieldSelectionWidget({super.key, required this.arrowFieldKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final documentSigningState = ref.watch(documentSigningPageProvider);
    // final documentSigningViewModel =
    //     ref.read(documentSigningPageProvider.notifier);

    return Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(27, 75, 185, 0.2),
              blurRadius: 13,
              spreadRadius: 0,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (documentSigningState.controls.isNotEmpty)
              H4Regular(
                  text:
                      'Field ${documentSigningState.currentControlField + 1}/${documentSigningState.controls.length}'),
            Expanded(
              child: Container(),
            ),
            FieldSelectionArrows(arrowFieldKey: arrowFieldKey),
          ],
        ));
  }
}
