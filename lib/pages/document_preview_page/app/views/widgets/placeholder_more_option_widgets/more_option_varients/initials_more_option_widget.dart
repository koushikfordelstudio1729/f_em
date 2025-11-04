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

class InitialsOptionsWidget extends ConsumerWidget {
  const InitialsOptionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);
    final selectedElement = state.selectedElement;

    final globalEnvelope = ref.watch(globalEnvelopeProvider);
    final allParticipants = globalEnvelope.envelope.participants ?? [];

    // Filter only signer participants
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
                        'More options'),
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
                //   label: AppLocalizations.of(context)?.select_page ?? 'Select page',
                //   selectedValue: "Current page",
                //   items: const [
                //     "Current page",
                //     "First",
                //     "Last",
                //     "All",
                //     "Even pages",
                //     "Odd pages",
                //     "Specify"
                //   ],
                //   isInfo: true,
                //   onInfoClicked: () => ShowInfoBottomSheet.show(
                //     context,
                //     AppLocalizations.of(context)?.select_page_info ??
                //         'Choose the page where the initials field will be positioned.',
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
                    AppLocalizations.of(context)
                            ?.specify_a_unique_tag_name_for_this_initials_field ??
                        'Specify a unique tag name for this initials field.',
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
                  text: AppLocalizations.of(context)?.initial_position ??
                      "Initial position",
                  color: AppColors.brandNeutral500,
                ),
                const SizedBox(height: 12),
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.top ?? 'Top',
                  hintText:
                      AppLocalizations.of(context)?.enter_vertical_position ??
                          'Enter vertical position',
                  initialValue: selectedElement?.position.dy.toString() ?? '0',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.top_position_info ??
                        'Specify the vertical position in pixels.',
                  ),
                  onChanged: (value) {
                    final currentPosition =
                        selectedElement?.position ?? const Offset(0, 0);
                    final newY = double.tryParse(value) ?? currentPosition.dy;
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      newPosition: Offset(currentPosition.dx, newY),
                    );
                  },
                ),

                const SizedBox(height: 20),
                // Position Fields using Offset
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.left ?? 'Left',
                  hintText: AppLocalizations.of(context)
                          ?.enter_horizontical_position ??
                      'Enter horizontal position',
                  initialValue: selectedElement?.position.dx.toString() ?? '0',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.left_position_info ??
                        'Specify the horizontal position in pixels.',
                  ),
                  onChanged: (value) {
                    final currentPosition =
                        selectedElement?.position ?? const Offset(0, 0);
                    final newX = double.tryParse(value) ?? currentPosition.dx;
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      newPosition: Offset(newX, currentPosition.dy),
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
      case "First page":
        return 0;
      case "Last page":
        return -1;
      default:
        return -1; // Current page
    }
  }
}
