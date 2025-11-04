import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/switch/app/views/custom_switch.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/e_stamping_confirmation_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/e_stamping_info_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EStampingFormBottomsheet extends ConsumerStatefulWidget {
  const EStampingFormBottomsheet({super.key});

  @override
  ConsumerState<EStampingFormBottomsheet> createState() =>
      _EStampingFormBottomsheetState();
}

class _EStampingFormBottomsheetState
    extends ConsumerState<EStampingFormBottomsheet> {
  bool isEnabled = false;
  bool shouldCollectFromParticipantValue = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final isEstampingEnabled =
          ref.watch(documentPreviewPageProvider).eStampingEnabled;

      final shouldCollectFromParticipant = ref
          .watch(documentPreviewPageProvider)
          .estampingEntity
          .shouldCollectFromParticipant;
      setState(() {
        isEnabled = isEstampingEnabled;
        shouldCollectFromParticipantValue = shouldCollectFromParticipant;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(authProvider).user;
    final state = ref.watch(documentPreviewPageProvider);
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final localizations = AppLocalizations.of(context);
    final estampingEntity = state.estampingEntity;
    final envelopeState = ref.watch(globalEnvelopeProvider);
    final isCurrentUserinList = (envelopeState.envelope.participants ?? [])
        .any((p) => p.email == currentUser!.email);

    bool canApply() {
      if (isEnabled) {
        switch (state.estampingEntity.mode) {
          case EStampingModes.offline:
            return true;
          case EStampingModes.online:
            if (!isCurrentUserinList) {
              return estampingEntity.amount != null &&
                  estampingEntity.amount.toString().isNotEmpty;
            }
            return true;
        }
      } else {
        return false;
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H3Medium(
                text: localizations?.estamping ?? 'eStamping',
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      B3Medium(
                        text: localizations?.enable_eStamping ??
                            'Enable eStamping',
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          openCustomBottomSheet(
                            context: context,
                            child: EStampingInfoBottomsheet(),
                          );
                        },
                        child: SvgPicture.asset(
                          AppIcons.infoIcon,
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(
                            AppColors.brandNeutral600,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  CustomSwitch(
                    value: isEnabled,
                    onChanged: (value) {
                      setState(() {
                        isEnabled = value;
                      });
                      if (!value) {
                        viewModel.disableEstamping();
                      }
                    },
                  ),
                ],
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: isEnabled
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          TextfieldDropdown<EStampingModes>(
                            label: localizations?.mode ?? 'Mode',
                            hintText: localizations?.mode_ex ?? 'e.g. Online',
                            selectedItem: state.estampingEntity.mode,
                            items: EStampingModes.values,
                            onItemSelected: (mode) {
                              viewModel.updateEstampingMode(mode);
                            },
                            getDisplayText: (mode) =>
                                mode.name[0].toUpperCase() +
                                mode.name.substring(1).toLowerCase(),
                          ),
                          const SizedBox(height: 20),
                          if (state.estampingEntity.mode ==
                                  EStampingModes.online &&
                              !isCurrentUserinList)
                            ...getOnlineModeOptions(ref, localizations),
                          if (state.estampingEntity.mode ==
                              EStampingModes.offline)
                            ...getOfflineModeOptions(ref, localizations),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.maxFinite,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: SolidButtonWidget(
            label: localizations?.apply ?? 'Apply',
            onPressed: canApply()
                ? () {
                    Navigator.of(context).pop();
                    openCustomBottomSheet(
                      context: context,
                      child: const EStampingConfirmationSheet(),
                    );
                  }
                : null,
          ),
        ),
      ],
    );
  }

  List<Widget> getOnlineModeOptions(
      WidgetRef ref, AppLocalizations? localizations) {
    return [
      B3Medium(
        text: localizations?.amount ?? 'Amount',
      ),
      const SizedBox(height: 8),
      NumericTextfieldWidget(
        hintText: localizations?.amount_ex ?? 'e.g. ₹1,000',
        leadingIconPath: AppIcons.rupeesIcon,
        leadingIconSize: 16.0,
        onTextChanged: (value) {
          final parsedValue = value.isEmpty ? null : int.tryParse(value);
          ref
              .read(documentPreviewPageProvider.notifier)
              .updateEstampingAmount(value);
        },
        hasClearTextButton: true,
      ),
      const SizedBox(height: 20),
      CustomCheckbox(
        onTap: () {
          ref
              .read(documentPreviewPageProvider.notifier)
              .toggleshouldCollectFromParticipant();
          setState(() {
            shouldCollectFromParticipantValue =
                !shouldCollectFromParticipantValue;
          });
        },
        isChecked: shouldCollectFromParticipantValue,
        text: 'Collect from participant',
      ),
      const SizedBox(height: 7),
    ];
  }

  List<Widget> getOfflineModeOptions(
      WidgetRef ref, AppLocalizations? localizations) {
    return [
      TextfieldDropdown<String>(
        label: localizations?.state ?? 'State',
        hintText: localizations?.state_ex ?? 'e.g. Karnataka',
        selectedItem:
            ref.watch(documentPreviewPageProvider).estampingEntity.stateName ??
                'Karnataka',
        items: const ['Karnataka', 'Tamil Nadu', 'Andhra Pradesh'],
        onItemSelected: (stateName) {
          ref
              .read(documentPreviewPageProvider.notifier)
              .updateEstampingStateName(stateName);
        },
        getDisplayText: (stateName) => stateName,
      ),
      const SizedBox(height: 20),
      TextfieldDropdown<int>(
        label: localizations?.denomination ?? 'Denomination',
        hintText: localizations?.denomination_hint ?? 'e.g. ₹200',
        selectedItem: ref
                .watch(documentPreviewPageProvider)
                .estampingEntity
                .denomination ??
            200,
        items: const [10, 20, 50, 100, 200, 500],
        onItemSelected: (denomination) {
          ref
              .read(documentPreviewPageProvider.notifier)
              .updateEstampingDenomination(denomination);
        },
        getDisplayText: (denomination) => denomination.toString(),
      ),
    ];
  }
}
