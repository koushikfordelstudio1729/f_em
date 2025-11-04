import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/assignee_selection_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_alphanumeric_field.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_dropdown.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_footer.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_toggle.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/show_info_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CheckboxMoreOptionsWidget extends ConsumerWidget {
  const CheckboxMoreOptionsWidget({Key? key}) : super(key: key);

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

    if (selectedElement == null) {
      return const SizedBox.shrink();
    }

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

                // Mandatory Toggle
                MoreOptionToggle(
                  label: AppLocalizations.of(context)?.mandatory ?? 'Mandatory',
                  value: selectedElement.isMandetory ?? false,
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.mandatory_info ??
                        'Activating the mandatory toggle will indicate that the field requires input.',
                  ),
                  onChanged: (value) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement,
                      isMandetory: value,
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Assigned To Dropdown
                MoreOptionDropdown<ParticipantEntity>(
                  label: AppLocalizations.of(context)?.assigned_to ??
                      'Assigned to',
                  selectedValue: selectedElement.participant,
                  items: signerParticipants,
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.assigned_to_info ??
                        'This field is linked to the signatory selected from the dropdown.',
                  ),
                  onItemSelected: (participant) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement,
                      participant: participant,
                    );
                  },
                  getDisplayText: (participant) => participant.name ?? '',
                  onClick: (context) {
                    openCustomBottomSheet(
                      context: context,
                      child: AssigneeSelectionWidget(
                        participants: allParticipants,
                        currentParticipant: allParticipants
                            .indexOf(selectedElement.participant!),
                        onParticipantSelected: (newIndex) {
                          if (allParticipants.isNotEmpty &&
                              newIndex < allParticipants.length) {
                            viewModel.updateDraggableElement(
                              draggableElement: selectedElement,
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

                // Group Name Field
                MoreOptionAlphanumericField(
                  label:
                      AppLocalizations.of(context)?.group_name ?? 'Group name',
                  hintText: AppLocalizations.of(context)?.group_name_hint ??
                      'Test group',
                  initialValue: selectedElement.groupName ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.group_name_info ??
                        'This field is for entering the group\'s name.',
                  ),
                  onChanged: (value) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement,
                      groupName: value,
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Placeholder Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.placeholder ??
                      'Placeholder',
                  hintText: AppLocalizations.of(context)?.placeholder_hint ??
                      'This is placeholder',
                  initialValue: selectedElement.placeholder ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.placeholder_info ??
                        'Enter placeholder text that will be shown in the input field.',
                  ),
                  onChanged: (value) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement,
                      placeholder: value,
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Tag Name Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.tag_name ?? 'Tag name',
                  hintText: AppLocalizations.of(context)?.tag_name_hint ??
                      'This is tag name',
                  initialValue: selectedElement.tagName ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.tag_name_info ??
                        'The tag name should be the same as the column header in the xls/csv file.',
                  ),
                  onChanged: (value) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement,
                      tagName: value,
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Caption Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.caption ?? 'Caption',
                  hintText: AppLocalizations.of(context)?.caption_hint ??
                      'Caption for test purpose',
                  initialValue: selectedElement.caption ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.caption_info ??
                        'Enter caption text that will appear below the field.',
                  ),
                  onChanged: (value) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement,
                      caption: value,
                    );
                  },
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
}
