// // stamp

// import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_footer.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:em_signer_flutter/commons/constants/app_colors.dart';
// import 'package:em_signer_flutter/commons/constants/app_icons.dart';
// import 'package:em_signer_flutter/commons/theming/app_borders.dart';

// class StampOptionsWidget extends ConsumerWidget {
//   const StampOptionsWidget({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Column(
//       children: [
//         Expanded(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 H3Medium(text: 'Upload company stamp'),
//                 const SizedBox(height: 16),
//                 _buildUploadCompanyStampField(),
//               ],
//             ),
//           ),
//         ),
//         MoreOptionFooter(
//           onApply: () => Navigator.of(context).pop(),
//         ),
//       ],
//     );
//   }

//   Widget _buildUploadCompanyStampField() {
//     return GestureDetector(
//       onTap: () {
//         // Handle upload
//       },
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: ShapeDecoration(
//           shape: AppBorders.dashedBorder(
//             dashWidth: 6.0,
//             dashSpace: 6.0,
//             strokeWidth: 1.0,
//             color: AppColors.brandNeutral400,
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 48,
//               height: 48,
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: AppColors.accentPurple100,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: SvgPicture.asset(
//                 AppIcons.fileUploadIcon,
//                 colorFilter: const ColorFilter.mode(
//                   AppColors.brandPrimary600,
//                   BlendMode.srcIn,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             H4Medium(
//               text: 'Click to upload',
//               color: AppColors.brandPrimary600,
//             ),
//             const SizedBox(height: 4),
//             B4Regular(
//               text:
//                   'Add any supporting documents that may be required by signatories/reviewers to refer',
//               color: AppColors.brandNeutral500,
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/show_info_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_alphanumeric_field.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_dropdown.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_footer.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/assignee_selection_widget.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class StampOptionsWidget extends ConsumerWidget {
  const StampOptionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);
    final selectedElement = state.selectedElement;

    final globalEnvelope = ref.watch(globalEnvelopeProvider);
    final allParticipants = globalEnvelope.envelope.participants ?? [];

    final signerParticipants =
        allParticipants.where((p) => p.role == ParticipantRole.signer).toList();

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H3Medium(
                  text: AppLocalizations.of(context)?.more_options ??
                      'More options',
                ),
                const SizedBox(height: 20),

                // Assigned To Dropdown
                MoreOptionDropdown<ParticipantEntity>(
                  label: AppLocalizations.of(context)?.assigned_to ??
                      'Assigned to',
                  selectedValue:
                      selectedElement?.participant ?? signerParticipants.first,
                  items: signerParticipants,
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.assigned_to_info ??
                        'This field is linked to the signatory selected from the dropdown.',
                  ),
                  onItemSelected: (participant) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      participant: participant,
                    );
                  },
                  getDisplayText: (participant) => participant.name ?? '',
                  onClick: (context) {
                    openCustomBottomSheet(
                      context: context,
                      child: AssigneeSelectionWidget(
                        participants: allParticipants,
                        currentParticipant: allParticipants.indexOf(
                            selectedElement?.participant ??
                                allParticipants.first),
                        onParticipantSelected: (newIndex) {
                          if (allParticipants.isNotEmpty &&
                              newIndex < allParticipants.length) {
                            viewModel.updateDraggableElement(
                              draggableElement: selectedElement!,
                              participant: allParticipants[newIndex],
                            );
                          }
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Select Page Dropdown
                // MoreOptionDropdown<String>(
                //   label: AppLocalizations.of(context)?.select_page ??
                //       'Select page',
                //   selectedValue: AppLocalizations.of(context)?.current_page ??
                //       'Current page',
                //   items: [
                //     AppLocalizations.of(context)?.current_page ??
                //         'Current page',
                //     AppLocalizations.of(context)?.first_page ?? 'First page',
                //     AppLocalizations.of(context)?.last_page ?? 'Last page',
                //   ],
                //   isInfo: true,
                //   onInfoClicked: () => ShowInfoBottomSheet.show(
                //     context,
                //     AppLocalizations.of(context)?.select_page_info ??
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

                // Tag Name Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.tag_name ?? 'Tag name',
                  hintText: AppLocalizations.of(context)?.enter_tag_name ??
                      'Enter tag name',
                  initialValue: selectedElement?.tagName ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.tag_name_info ??
                        'Specify a unique tag name for this stamp field.',
                  ),
                  onChanged: (value) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      tagName: value,
                    );
                  },
                ),
                const SizedBox(height: 20),

                B4Medium(
                  text: AppLocalizations.of(context)?.position ?? 'Position',
                  color: AppColors.brandNeutral500,
                ),
                const SizedBox(height: 12),

                // X Position Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.left ?? 'Left',
                  hintText: AppLocalizations.of(context)
                          ?.enter_horizontical_position ??
                      'Enter horizontal position',
                  initialValue: selectedElement?.position.dx.toString() ?? '48',
                  onChanged: (value) {
                    final currentPosition =
                        selectedElement?.position ?? const Offset(48, 64);
                    final newX = double.tryParse(value) ?? currentPosition.dx;
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      newPosition: Offset(newX, currentPosition.dy),
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Y Position Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.top ?? 'Top',
                  hintText:
                      AppLocalizations.of(context)?.enter_vertical_position ??
                          'Enter vertical position',
                  initialValue: selectedElement?.position.dy.toString() ?? '64',
                  onChanged: (value) {
                    final currentPosition =
                        selectedElement?.position ?? const Offset(48, 64);
                    final newY = double.tryParse(value) ?? currentPosition.dy;
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      newPosition: Offset(currentPosition.dx, newY),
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
    );
  }

  int _convertPageToIndex(String selection) {
    switch (selection) {
      case 'First page':
        return 0;
      case 'Last page':
        return -1;
      default:
        return -1; // Current page
    }
  }
}
