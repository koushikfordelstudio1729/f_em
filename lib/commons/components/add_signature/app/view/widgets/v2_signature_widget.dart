import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/tab_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/other_reason_bottomsheet.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class V2SignatureWidget extends ConsumerStatefulWidget {
  final FlowType flowType;
  const V2SignatureWidget({
    super.key,
    required this.flowType,
  });

  @override
  ConsumerState<V2SignatureWidget> createState() => _V2SignatureWidgetState();
}

class _V2SignatureWidgetState extends ConsumerState<V2SignatureWidget> {
  final locationController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  

  void _onNameChanged() {
    ref.read(signatureProvider.notifier).onNameChanged(_nameController.text);
  }

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onNameChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(signatureProvider.notifier)
          .updateSigningReason('I approve this document');
    });

    locationController.text = ref.read(signatureProvider).location;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    locationController.text = ref.read(signatureProvider).location;
  }

  @override
  void dispose() {
    _nameController.removeListener(_onNameChanged);
    _nameController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);

    final docPreviewViewModel = ref.read(documentPreviewPageProvider.notifier);

    final documentSigningViewModel =
        ref.read(documentSigningPageProvider.notifier);
    final templatePageViewModel = ref.read(templatePageProvider.notifier);

    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.height < 700;

    final useCompactLayout =
        isSmallScreen && signatureState.showVisualAppearence;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.brandNeutral200),
          ),
          constraints: useCompactLayout
              ? BoxConstraints(maxHeight: screenSize.height * 0.15)
              : null,
          child: useCompactLayout
              ? SingleChildScrollView(
                  child: _buildLocationAndReasonField(context, ref),
                )
              : _buildLocationAndReasonField(context, ref),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomCheckbox(
            onTap: () {
              signatureViewModel.toggleShowVisualAppearence();
            },
            isChecked: signatureState.showVisualAppearence,
            text: 'Show visual appearance',
          ),
        ),
        Padding(padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 16),
          child: B5Medium(text: '(Leaving this unchecked will use a default visual appearance for your digital signature on the PDF document)',),
        ),
        const SizedBox(height: 20),
        if (signatureState.showVisualAppearence)
          Flexible(
            child: SignatureTabContent(
              nameController: _nameController,
              isInitials: false,
            ),
          )
        else
          Expanded(child: Container()),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: const Border(top: BorderSide(color: Color(0xFFEEEEEE))),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            16 + MediaQuery.of(context).padding.bottom,
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: AppLocalizations.of(context)?.reset ?? 'Reset',
                  labelColor: AppColors.brandPrimary600,
                  borderColor: AppColors.brandPrimary600,
                  onPressed: () {
                    locationController.clear();
                    signatureViewModel.resetLocationAndReason();
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SolidButtonWidget(
                  label: AppLocalizations.of(context)?.proceed_to_sign ??
                      'Proceed to sign',
                  onPressed: signatureViewModel.isValidSigningReason()
                      ? () async {
                          signatureViewModel.startLoading();
                          widget.flowType == FlowType.initiationFlow
                              ? await docPreviewViewModel.handleV2Process(
                                  context, ref)
                              : widget.flowType == FlowType.signingFlow
                                  ? await documentSigningViewModel
                                      .openAadarVerificationView(
                                      context,
                                      ref,
                                    )
                                  : widget.flowType == FlowType.templateFlow
                                      ? await templatePageViewModel
                                          .handleV2Process(
                                          context,
                                          ref,
                                        )
                                      : null;

                          signatureViewModel.stopLoading();
                        }
                      : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLocationAndReasonField(
    BuildContext context,
    WidgetRef ref,
  ) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: 'Location'),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: TextFormField(
            style: TextStyles.b3Medium(),
            controller: locationController,
            enabled: true,
            decoration: InputDecoration(
              isCollapsed: true,
              contentPadding: const EdgeInsetsDirectional.symmetric(
                vertical: 12.0,
                horizontal: 16.0,
              ),
              hintText: 'e.g. Bengaluru, Karnataka 562149, India',
              hintStyle: TextStyles.b3Medium(
                color: AppColors.brandNeutral400,
              ),
              suffixIconConstraints: const BoxConstraints(
                maxHeight: 18.0,
                maxWidth: 60.0,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(
                  color: AppColors.brandNeutral200,
                  width: 1.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(
                  color: AppColors.brandNeutral200,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(
                  color: AppColors.brandNeutral400,
                  width: 1.0,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(
                  color: AppColors.brandNeutral200,
                  width: 1.0,
                ),
              ),
            ),
            inputFormatters: [
              LengthLimitingTextInputFormatter(200),
              FilteringTextInputFormatter.deny(RegExp(r'^\s')),
              // This prevents typing a space as the first character
              TextInputFormatter.withFunction((oldValue, newValue) {
                // If the field was empty and new value starts with space, reject it
                if (oldValue.text.isEmpty && newValue.text.startsWith(' ')) {
                  
                  return oldValue;
                }
                // If we're editing in the middle and adding text that would create a leading space, reject it
                if (newValue.text.startsWith(' ')) {
                  
                  return oldValue;
                }
                
                // Otherwise accept the new value
                return newValue;
              }),
            ],
            onChanged: (location) {
              if (location.isNotEmpty && location.trim().isNotEmpty) {
                signatureViewModel.updatelocation(location);
              }
              else if(locationController.text.isNotEmpty && locationController.text.trim().isNotEmpty){
                signatureViewModel.updatelocation(locationController.text);
              }
            },
            onTapOutside: (_) {
              FocusScope.of(context).unfocus();
            },
          ),
        ),
        const SizedBox(height: 24),
        TextfieldDropdown<String>(
          label: 'Reason*',
          hintText: 'Select a reason',
          selectedItem: signatureState.signingReason ?? 'I approve this document',
          items: const [
            'I approve this document',
            'I have reviewed this document',
            'I am the author of this document',
            'I approve and eSign using Aadhaar',
            'Other reason',
          ],
          onItemSelected: (reason) {
            if (reason == 'Other reason') {
              Future.delayed(const Duration(milliseconds: 100), () {
                openCustomBottomSheet(
                  context: context,
                  child: OtherReasonBottomsheet(
                    onReasonSubmitted: (customReason) {
                      signatureViewModel.updateSigningReason(customReason);
                    },
                  ),
                );
              });
            } else {
              signatureViewModel.updateSigningReason(reason);
            }
          },
          getDisplayText: (reason) => reason,
          isDisabled: false,
        ),
      ],
    );
  }
}
