import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_dropdown.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_footer.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/show_info_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class QrCodeOptionsWidget extends ConsumerWidget {
  const QrCodeOptionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);
    final selectedElement = state.selectedElement;

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.15, // Adjusted height
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  H3Medium(
                      text: AppLocalizations.of(context)?.more_options ??
                          'More options'),
                  const SizedBox(height: 20), // Using consistent 20px spacing

                  // Select Page Dropdown
                  // MoreOptionDropdown<String>(
                  //   label: AppLocalizations.of(context)?.select_page ??
                  //       'Select Page',
                  //   selectedValue: "Current page",
                  //   items: const ["Current page", "All pages", "Custom pages"],
                  //   isInfo: true,
                  //   onInfoClicked: () => ShowInfoBottomSheet.show(
                  //     context,
                  //     AppLocalizations.of(context)?.choose_the_page_where_this_field_will_be_positioned ??
                  //         'Choose the page where this field will be positioned.',
                  //   ),
                  //   onItemSelected: (value) {
                  //     viewModel.updateDraggableElement(
                  //       draggableElement: selectedElement!,
                  //       selectedPage: _convertPageToIndex(value),
                  //     );
                  //   },
                  //   getDisplayText: (value) => value,
                  // ),
                  // const SizedBox(height: 20),

                  // Hybrid QR Toggle
                  MoreOptionToggle(
                    label:
                        AppLocalizations.of(context)?.hybrid_qr ?? 'Hybrid QR',
                    value: selectedElement?.isHybridQr ?? false,
                    isInfo: true,
                    onInfoClicked: () => ShowInfoBottomSheet.show(
                      context,
                      AppLocalizations.of(context)?.hybrid_qr_info ??
                          'Enable hybrid QR code functionality for this element.',
                    ),
                    onChanged: (value) {
                      viewModel.updateDraggableElement(
                        draggableElement: selectedElement!,
                        isHybridQr: value,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          MoreOptionFooter(
            onApply: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  int _convertPageToIndex(String page) {
    switch (page) {
      case "All pages":
        return -1;
      case "Custom pages":
        return -2;
      default:
        return 0;
    }
  }
}
