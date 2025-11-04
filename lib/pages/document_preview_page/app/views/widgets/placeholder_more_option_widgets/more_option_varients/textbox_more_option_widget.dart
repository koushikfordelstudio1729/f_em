import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/viewmodels/signing_document_preview_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_numeric_field.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_alphanumeric_field.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_dropdown.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_toggle.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_footer.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/font_setting_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/box_view_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/show_info_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/assignee_selection_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TextboxOptionsWidget extends ConsumerWidget {
  const TextboxOptionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);
    final selectedElement = state.selectedElement;

    final globalEnvelope = ref.watch(globalEnvelopeProvider);
    final allParticipants = globalEnvelope.envelope.participants ?? [];
    final signerParticipants =
        allParticipants.where((p) => p.role == ParticipantRole.signer).toList();

    final List<String> validations = [
      'Email',
      'Numbers',
      'Letters',
      'Date (dd/mm/yyyy)',
      'Date (mm/dd/yyyy)',
      'Date (yyyy/mm/dd)'
    ];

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
                const SizedBox(height: 24),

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
                        currentParticipant: allParticipants.indexOf(
                          selectedElement.participant!,
                        ),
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

                // Font Settings
                FontSettingsWidget(element: selectedElement),
                const SizedBox(height: 20),

                // Box View Widget
                BoxViewWidget(
                  draggableElement: selectedElement,
                  boxViewEnabled: selectedElement.boxCount != null,
                  boxCount: selectedElement.boxCount,
                ),
                const SizedBox(height: 20),

                // Placeholder Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.placeholder ??
                      'Placeholder',
                  hintText: AppLocalizations.of(context)?.placeholder_hint ??
                      'Enter placeholder',
                  initialValue: selectedElement.placeholder ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.placeholder_info ??
                        'This field is used to display the placeholder text within the input area.',
                  ),
                  onChanged: (value) => _updateElement(
                    viewModel,
                    selectedElement,
                    placeholder: value,
                  ),
                ),
                const SizedBox(height: 20),

                // Max Length Field
                MoreOptionNumericField(
                  label:
                      AppLocalizations.of(context)?.max_length ?? 'Max length',
                  hintText: AppLocalizations.of(context)?.max_length_hint ??
                      'Enter max length',
                  initialValue: selectedElement.maxLength?.toString() ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.max_length_info ??
                        'Specify the maximum number of characters allowed for the placeholder text.',
                  ),
                  onChanged: (value) => _updateElement(
                    viewModel,
                    selectedElement,
                    maxLength: int.tryParse(value),
                  ),
                ),
                const SizedBox(height: 20),

                // Tooltip Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.tooltip ?? 'Tool tip',
                  hintText: AppLocalizations.of(context)?.tooltip_hint ??
                      'Enter tooltip text',
                  initialValue: selectedElement.toolTip ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.tooltip_info ??
                        'Enter tooltips to provide guidance when users hover their mouse over text boxes.',
                  ),
                  onChanged: (value) => _updateElement(
                    viewModel,
                    selectedElement,
                    toolTip: value,
                  ),
                ),
                const SizedBox(height: 20),

                // Validation Dropdown
                MoreOptionDropdown<String>(
                  label:
                      AppLocalizations.of(context)?.validation ?? 'Validation',
                  selectedValue: selectedElement.validation ?? validations[0],
                  items: validations,
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.validation_info ??
                        'Explore various validation options available to ensure accurate data entry.',
                  ),
                  onItemSelected: (value) => _updateElement(
                    viewModel,
                    selectedElement,
                    validation: value,
                  ),
                  getDisplayText: (value) => value,
                ),
                const SizedBox(height: 20),

                // Caption Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.caption ?? 'Caption',
                  hintText: AppLocalizations.of(context)?.caption_hint ??
                      'Enter caption',
                  initialValue: selectedElement.caption ?? '',
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.caption_info ??
                        'This field is designated for entering the text that will be used as the caption.',
                  ),
                  onChanged: (value) => _updateElement(
                    viewModel,
                    selectedElement,
                    caption: value,
                  ),
                ),
                const SizedBox(height: 20),

                // Multiline Toggle
                MoreOptionToggle(
                  label: AppLocalizations.of(context)?.multiline ?? 'Multiline',
                  value: selectedElement.isMultiline ?? false,
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.multiline_info ??
                        'Toggling this field ON will allow the content to wrap to multiple lines.',
                  ),
                  onChanged: (value) => _updateElement(
                    viewModel,
                    selectedElement,
                    isMultiline: value,
                  ),
                ),
                const SizedBox(height: 20),

                // QR Code Toggle
                MoreOptionToggle(
                  label: AppLocalizations.of(context)?.qr_code ?? 'QR code',
                  value: selectedElement.isQrEnabled ?? false,
                  isInfo: true,
                  isOptional: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.qr_code_info ??
                        'Check the boxes next to the details you want to include when the QR code is scanned.',
                  ),
                  onChanged: (value) => _updateElement(
                    viewModel,
                    selectedElement,
                    isQrEnabled: value,
                  ),
                ),
                const SizedBox(height: 40),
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

  void _updateElement(
    SigningDocumentPreviewPageViewmodel viewModel,
    DraggableElementEntity element, {
    String? placeholder,
    int? maxLength,
    String? toolTip,
    String? validation,
    String? caption,
    bool? isMultiline,
    bool? isQrEnabled,
    String? font,
    int? fontSize,
    AlignmentType? alignment,
    bool? isBold,
    bool? isItalic,
    int? boxCount,
  }) {
    viewModel.updateDraggableElement(
      draggableElement: element,
      placeholder: placeholder,
      maxLength: maxLength,
      toolTip: toolTip,
      validation: validation,
      caption: caption,
      isMultiline: isMultiline,
      isQrEnabled: isQrEnabled,
      font: font,
      fontSize: fontSize,
      alignment: alignment,
      isBold: isBold,
      isItalic: isItalic,
      boxCount: boxCount,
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
}
