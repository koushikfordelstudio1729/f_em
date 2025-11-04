import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/dropdown_checkbox.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_alphanumeric_field.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_dropdown.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_toggle.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_footer.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/show_info_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/assignee_selection_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SignatureOptionsWidget extends ConsumerWidget {
  const SignatureOptionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);
    final selectedElement = state.selectedElement;

    final globalEnvelope = ref.watch(globalEnvelopeProvider);
    final allParticipants = globalEnvelope.envelope.participants ?? [];

    final signerParticipants =
        allParticipants.where((p) => p.role == ParticipantRole.signer).toList();

    final List<String> pages = ['Current page', 'Page 1', 'Page 2'];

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
                const SizedBox(height: 24),

                // Select Page Dropdown
                // MoreOptionDropdown<String>(
                //   label: AppLocalizations.of(context)?.select_page ??
                //       'Select page',
                //   selectedValue: pages.first,
                //   items: pages,
                //   isInfo: true,
                //   onInfoClicked: () => ShowInfoBottomSheet.show(
                //     context,
                //     AppLocalizations.of(context)?.select_page_info ??
                //         'Choose the page where this field will be positioned.',
                //   ),
                //   onItemSelected: (value) {
                //     viewModel.updateDraggableElement(
                //       draggableElement: selectedElement!,
                //       selectedPage: pages.indexOf(value),
                //     );
                //   },
                //   getDisplayText: (value) => value,
                // ),
                // const SizedBox(height: 24),

                // Authentication Dropdown
                CheckboxDropdown<String>(
                  label: AppLocalizations.of(context)?.authentication ??
                      'Authentication',
                  selectedValues: selectedElement?.authenticationType ?? [],
                  items: [
                    AppLocalizations.of(context)?.select_all ?? 'Select all',
                    AppLocalizations.of(context)?.otp ??
                        'One-time password (OTP)',
                    AppLocalizations.of(context)?.uae_pass ?? 'UAE pass',
                  ],
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.authentication_info ??
                        'Select the authentication method required for this signature.',
                  ),
                  onItemSelected: (selectedValues) {
                    if (selectedValues.isNotEmpty) {
                      viewModel.updateDraggableElement(
                        draggableElement: selectedElement!,
                        authenticationType: selectedValues,
                      );
                    }
                  },
                  getDisplayText: (value) => value,
                ),

                if(signerParticipants.isNotEmpty && signerParticipants.first.subscriberId! != ref.watch(authProvider).user!.subscriberId)
                const SizedBox(height: 24),
                // SignatureType Dropdown
                if(signerParticipants.isNotEmpty && signerParticipants.first.subscriberId! != ref.watch(authProvider).user!.subscriberId)
                CheckboxDropdown(label: 'Signature Type', selectedValues: selectedElement?.signatureTypes ?? [], items:[
                  AppLocalizations.of(context)?.select_all ?? 'Select all',
                  AppLocalizations.of(context)?.eSignature ?? 'eSignature',
                  AppLocalizations.of(context)?.pan_aadhar_kyc_based_esign_v3 ?? 'PAN/Aadhaar KYC based eSign V3',
                  AppLocalizations.of(context)?.aadhaar_based_eSign_v2 ?? 'Aadhaar based eSign'
                ], onItemSelected: (selectedValues){
                  if(selectedValues.isNotEmpty){
                    viewModel.updateDraggableElement(draggableElement: selectedElement!, signatureTypes: selectedValues.cast<String>());
                  }
                }, 
                onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.signature_type_info ??
                        'Select the signaturetype method required to sign this document.',
                  ),
                isInfo: true,
                getDisplayText: (value) => value, ),

                const SizedBox(height: 24),

                // Additional Verification Dropdown
                CheckboxDropdown<String>(
                  label:
                      AppLocalizations.of(context)?.additional_verification ??
                          'Additional verification',
                  selectedValues: selectedElement?.additionalVerification ?? [],
                  items: [
                    AppLocalizations.of(context)?.select_all ?? 'Select all',
                    AppLocalizations.of(context)?.liveness_check ??
                        'Liveness check',
                    AppLocalizations.of(context)?.verify_demographic_data ??
                        'Verify demographic data',
                  ],
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)
                            ?.additional_verification_info ??
                        'Select additional verification methods required for this signature.',
                  ),
                  onItemSelected: (selectedValues) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      additionalVerification: selectedValues,
                    );
                  },
                  getDisplayText: (value) => value,
                ),
                const SizedBox(height: 24),

                // Invisible Toggle
                MoreOptionToggle(
                  label: AppLocalizations.of(context)?.invisible ?? 'Invisible',
                  value: selectedElement?.isInvisible ?? false,
                  isInfo: true,
                  onInfoClicked: () => ShowInfoBottomSheet.show(
                    context,
                    AppLocalizations.of(context)?.invisible_info ??
                        'Toggle to make this field invisible in the final document.',
                  ),
                  onChanged: (value) {
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      isInvisible: value,
                    );
                  },
                ),
                const SizedBox(height: 20),

                B4Medium(
                  text: AppLocalizations.of(context)?.position ?? 'Position',
                  color: AppColors.brandNeutral500,
                ),
                const SizedBox(height: 8),

                // X Position Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.left ?? 'Left',
                  hintText: AppLocalizations.of(context)
                          ?.enter_horizontical_position ??
                      'Enter horizontal position',
                  initialValue: selectedElement?.position.dx.round().toString() ?? '64',
                  onChanged: (value) {
                    final currentPosition =
                        selectedElement?.position ?? const Offset(64, 64);
                    //final newX = double.tryParse(value) ?? currentPosition.dx;
                    final newX = (double.tryParse(value) ?? currentPosition.dy).round();
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      newPosition: Offset(newX as double, currentPosition.dy),
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Y Position Field
                MoreOptionAlphanumericField(
                  label: AppLocalizations.of(context)?.top ?? 'Top',
                  hintText:
                      AppLocalizations.of(context)?.enter_vertical_position ??
                          'Enter vertical position',
                  initialValue: selectedElement?.position.dy.round().toString() ?? '64',
                  onChanged: (value) {
                    final currentPosition =
                        selectedElement?.position ?? const Offset(64, 64);
                    //final newY = double.tryParse(value) ?? currentPosition.dy;
                    final newY = (double.tryParse(value) ?? currentPosition.dy).round();
                    viewModel.updateDraggableElement(
                      draggableElement: selectedElement!,
                      newPosition: Offset(currentPosition.dx.roundToDouble(), newY.toDouble()),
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
}
