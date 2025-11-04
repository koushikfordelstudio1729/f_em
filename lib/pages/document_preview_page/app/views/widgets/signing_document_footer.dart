import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/participant_selection_button.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_options_list.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/placeholder_options_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/signing_option_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/signing_options_list.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SigningDocumentFooter extends ConsumerWidget {
  final GlobalKey participantSelectionKey;
  final GlobalKey signingOptionsKey;
  final GlobalKey documentPreviewPageKey;
  final TransformationController transformationController;

  const SigningDocumentFooter({
    super.key,
    required this.participantSelectionKey,
    required this.signingOptionsKey,
    required this.documentPreviewPageKey,
    required this.transformationController,
  });

  String _getAddDataLabel(PlaceholderType type, BuildContext context) {
    switch (type) {
      case PlaceholderType.designation:
        return AppLocalizations.of(context)?.add_designation ??
            "Add Designation";
      case PlaceholderType.department:
        return AppLocalizations.of(context)?.add_department ?? "Add Dept";
      case PlaceholderType.name:
        return AppLocalizations.of(context)?.add_name ?? "Add Name";
      case PlaceholderType.mobile:
        return AppLocalizations.of(context)?.add_mobile ?? "Add Mobile";
      case PlaceholderType.email:
        return AppLocalizations.of(context)?.add_email ?? "Add Email";
      case PlaceholderType.idNumber:
        return AppLocalizations.of(context)?.add_id_number ?? "Add Id Number";
      case PlaceholderType.textbox:
        return AppLocalizations.of(context)?.add_text ?? "Add Text";
      case PlaceholderType.photo:
        return AppLocalizations.of(context)?.add_photo ?? "Add Photo";
      case PlaceholderType.stamp:
        return AppLocalizations.of(context)?.add_stamp ?? "Add Stamp";
      case PlaceholderType.signature:
        return AppLocalizations.of(context)?.add_signature ?? "Add Signature";
      case PlaceholderType.initials:
        return AppLocalizations.of(context)?.add_initials ?? "Add Initials";
      case PlaceholderType.checkbox:
        return AppLocalizations.of(context)?.fill_checkbox ?? "Fill Checkbox";
      case PlaceholderType.radio:
        return AppLocalizations.of(context)?.select_radio ?? "Select Radio";

      default:
        return "Add Data";
    }
  }

  PlaceholderOptionsEntity _getDeleteOption(
      BuildContext context, WidgetRef ref) {
    final previewState = ref.watch(documentPreviewPageProvider);
    final previewViewModel = ref.read(documentPreviewPageProvider.notifier);

    return PlaceholderOptionsEntity.action(
      name: 'Delete',
      icon: AppIcons.deleteIcon,
      iconColor: AppColors.stateRed700,
      backgroundColor: AppColors.stateRed100,
      textColor: AppColors.stateRed700,
      onTap: () {
        final selectedElement = previewState.selectedElement;
        if (selectedElement != null) {
          previewViewModel.deleteDraggableWidgetById(selectedElement.id);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No element selected to delete'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
    );
  }

  PlaceholderOptionsEntity _getFieldTypeOption(
      BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);

    return PlaceholderOptionsEntity.action(
      name: 'Field type',
      icon: AppIcons.editIcon,
      iconColor: AppColors.brandNeutral900,
      backgroundColor: AppColors.brandNeutral200,
      textColor: AppColors.brandNeutral900,
      onTap: () {
        if (state.selectedElement != null) {
          viewModel.updateDraggableElement(
            draggableElement: state.selectedElement!,
            isFieldTypeChange: true,
          );
        }
      },
    );
  }

  PlaceholderOptionsEntity? _getAddDataOption(
      BuildContext context, WidgetRef ref) {
    final previewState = ref.watch(documentPreviewPageProvider);
    final previewViewModel = ref.read(documentPreviewPageProvider.notifier);
    final currentUser = ref.watch(authProvider).user;

    final envelope = ref.watch(globalEnvelopeProvider).envelope;

    bool signatureNeeded = previewViewModel.isSignatureNeeded(
        envelope.participants!, currentUser!.email!, envelope.workflowtype);

    // Get the selected element and its participant
    final selectedElement = previewState.selectedElement;
    if (selectedElement == null) return null;

    // Check if current user is the participant for this placeholder
    final isCurrentUserPlaceholder =
        (selectedElement.participant!.email == currentUser.email) &&
            signatureNeeded;

    // Only return the option if it's the current user's placeholder
    if (!isCurrentUserPlaceholder) return null;

    // Don't show add data option for these types
    if ([
      // PlaceholderType.name,
      // PlaceholderType.email,
      PlaceholderType.qrCode,
      PlaceholderType.qrDisclaimer,
    ].contains(selectedElement.type)) {
      return null;
    }

    return PlaceholderOptionsEntity.action(
      name: _getAddDataLabel(selectedElement.type, context),
      icon: AppIcons.plusIcon,
      iconColor: AppColors.brandNeutral900,
      backgroundColor: AppColors.brandNeutral200,
      textColor: AppColors.brandNeutral900,
      onTap: () {
        previewViewModel.handleControlClick(context, selectedElement, ref);
      },
    );
  }

  PlaceholderOptionsEntity _getAddRadioOption(
      BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);

    return PlaceholderOptionsEntity.action(
      name: 'Add Radio',
      icon: AppIcons.plusIcon,
      iconColor: AppColors.brandNeutral900,
      backgroundColor: AppColors.brandNeutral200,
      textColor: AppColors.brandNeutral900,
      onTap: () {
        if (state.selectedElement != null) {
          final selectedRadio = state.selectedElement!;
          // Calculate new position 12px below the selected radio
          final newPosition = Offset(
            selectedRadio.position.dx,
            selectedRadio.position.dy + selectedRadio.size.height + 12,
          );

          // Create new radio button with same group name
          final newRadio = selectedRadio.copyWith(
            id: '${selectedRadio.label}_${DateTime.now().millisecondsSinceEpoch}',
            position: newPosition,
            // Maintain the same group name for radio group functionality
            groupName: selectedRadio.groupName,
            // Keep the same options list
            options: selectedRadio.options,
            selectedOptionIndex: 0, // Default to first option
          );

          // Add the new radio button to the state
          viewModel.addExistingDraggableElement(newRadio);
        }
      },
    );
  }

  PlaceholderOptionsEntity _getAddCheckboxOption(
      BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);

    return PlaceholderOptionsEntity.action(
      name: 'Add Checkbox',
      icon: AppIcons.plusIcon,
      iconColor: AppColors.brandNeutral900,
      backgroundColor: AppColors.brandNeutral200,
      textColor: AppColors.brandNeutral900,
      onTap: () {
        if (state.selectedElement != null) {
          final selectedCheckbox = state.selectedElement!;
          // Calculate new position 12px below the selected checkbox
          final newPosition = Offset(
            selectedCheckbox.position.dx,
            selectedCheckbox.position.dy + selectedCheckbox.size.height + 12,
          );

          // Create new checkbox with same group name
          final newCheckbox = selectedCheckbox.copyWith(
            id: '${selectedCheckbox.label}_${DateTime.now().millisecondsSinceEpoch}',
            position: newPosition,
            // Maintain the same group name for checkbox group functionality
            groupName: selectedCheckbox.groupName ??
                'checkbox_group_${DateTime.now().millisecondsSinceEpoch}',
            isChecked: false, // New checkbox starts unchecked
          );

          // Add the new checkbox to the state
          viewModel.addExistingDraggableElement(newCheckbox);
        }
      },
    );
  }

  PlaceholderOptionsEntity _getMoreOptionsButton(
      BuildContext context, WidgetRef ref) {
    final state = ref.watch(documentPreviewPageProvider);

    return PlaceholderOptionsEntity.action(
      name: 'More options',
      icon: AppIcons.moreIcon,
      iconColor: AppColors.brandNeutral900,
      backgroundColor: AppColors.brandNeutral200,
      textColor: AppColors.brandNeutral900,
      onTap: () {
        if (state.selectedElement != null) {
          openCustomBottomSheet(
            context: context,
            child: const MoreOptionsWidget(),
          );
        }
      },
    );
  }

  PlaceholderOptionsEntity _getAddFormElementOption(PlaceholderType type) {
    return PlaceholderOptionsEntity.action(
      name: 'Add ${type.toString().split('.').last}',
      icon: AppIcons.addIcon,
      iconColor: AppColors.brandNeutral900,
      backgroundColor: AppColors.brandNeutral200,
      textColor: AppColors.brandNeutral900,
      onTap: () => {},
    );
  }

  List<PlaceholderOptionsEntity> _getPlaceholderOptions(
      BuildContext context, WidgetRef ref) {
    final state = ref.watch(documentPreviewPageProvider);
    final selectedElementType = state.selectedElement?.type;

    if (selectedElementType == null) return [];

    List<PlaceholderOptionsEntity> options = [
      _getDeleteOption(context, ref),
      _getFieldTypeOption(context, ref),
    ];

    // Add the data option only if it's available (for current user's placeholder)
    final addDataOption = _getAddDataOption(context, ref);
    if (addDataOption != null) {
      options.add(addDataOption);
    }

    if (selectedElementType == PlaceholderType.radio) {
      options.add(_getAddRadioOption(context, ref));
    } else if (selectedElementType == PlaceholderType.checkbox) {
      options.add(_getAddCheckboxOption(context, ref));
    }

    options.add(_getMoreOptionsButton(context, ref));
    return options;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalEnvelope = ref.watch(globalEnvelopeProvider);
    final currentUser = ref.watch(authProvider).user;

    final previewState = ref.watch(documentPreviewPageProvider);
    final previewViewModel = ref.read(documentPreviewPageProvider.notifier);

    final participants = globalEnvelope.envelope.participants ?? [];
    final canProceed = (participants.length == 1 &&
            participants.first.email == currentUser!.email &&
            participants.first.role == ParticipantRole.reviewer)
        ? true
        : previewState.draggableElements.isNotEmpty;
    final isSelected = previewState.selectedElement?.id != 'null' &&
        previewState.selectedElement != null;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(27, 75, 185, 0.2),
            blurRadius: 24,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          if (isSelected &&
              (previewState.selectedElement?.isFieldTypeChange ?? false))
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: B3Regular(text: 'Change Field Type'),
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ParticipantSelectionButton(
                  currentParticipant: previewState.currentParticipantIndex,
                  participants: participants,
                  onParticipantSelected: (newIndex) {
                    previewViewModel.updateCurrentParticipant(newIndex);
                  },
                  buttonKey: participantSelectionKey,
                ),
              ],
            ),
          const SizedBox(height: 12),
          if (isSelected)
            Builder(
              builder: (context) {
                final isFieldTypeChange =
                    previewState.selectedElement?.isFieldTypeChange ?? false;
                print("isFieldTypeChange $isFieldTypeChange");

                if (isFieldTypeChange) {
                  return SigningOptionsList(
                    signingOptionsKey: signingOptionsKey,
                    documentPreviewPageKey: documentPreviewPageKey,
                    transformationController: transformationController,
                    onOptionSelected: (SigningOption option) {
                      if (previewState.selectedElement != null) {
                        previewViewModel.updateDraggableElement(
                          draggableElement: previewState.selectedElement!,
                          type: option.type,
                          isFieldTypeChange: false,
                        );
                      }
                    },
                  );
                } else {
                  return PlaceholderOptionsList(
                    options: _getPlaceholderOptions(context, ref),
                    signingOptionsKey: signingOptionsKey,
                    documentPreviewPageKey: documentPreviewPageKey,
                    transformationController: transformationController,
                    enableDrag: false,
                    hasWhiteBorder: true,
                  );
                }
              },
            )
          else
            SigningOptionsList(
              signingOptionsKey: signingOptionsKey,
              documentPreviewPageKey: documentPreviewPageKey,
              transformationController: transformationController,
            ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            width: double.maxFinite,
            child: SolidButtonWidget(
              label: 'Proceed',
              onPressed: canProceed
                  ? () {
                      previewViewModel.showNotAllSignersAssignedWarning(
                          context, ref);
                    }
                  : null,
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
