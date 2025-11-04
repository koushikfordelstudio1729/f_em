import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/action_buttons_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/tab_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/other_reason_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ESignatureWidget extends ConsumerStatefulWidget {
  final Function(String?) onSignatureCreated;
  final VoidCallback? onCancel;
  final bool isInitials;
  final bool isBulkSign;
  final FlowType flowType;
  final List<Map<String, dynamic>> bulkWorkFlowDetails;

  const ESignatureWidget(
      {super.key,
      required this.onSignatureCreated,
      this.onCancel,
      this.isInitials = false,
      this.isBulkSign = false,
      required this.flowType,
      this.bulkWorkFlowDetails = const []});

  @override
  ConsumerState<ESignatureWidget> createState() => _ESignatureWidgetState();
}

class _ESignatureWidgetState extends ConsumerState<ESignatureWidget> {
  final TextEditingController _nameController = TextEditingController();
  final locationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onNameChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(signatureProvider.notifier).setIsInitials(widget.isInitials);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(signatureProvider.notifier)
          .updateSigningReason('I approve this document');
    });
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

  void _onNameChanged() {
    ref.read(signatureProvider.notifier).onNameChanged(_nameController.text);
  }

  @override
  Widget build(BuildContext context) {
    final signatureState = ref.watch(signatureProvider);
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final currentUser = ref.watch(authProvider).user;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (currentUser?.isHsmEnabled == true ||
            currentUser?.isAzureKeyVaultEnabled == true)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextfieldDropdown<HsmCertificateEntity>(
                  label: AppLocalizations.of(context)?.certificate ??
                      'Certificate',
                  bottomSheetHeader:
                      AppLocalizations.of(context)?.certificates ??
                          'Certificates',
                  hintText:
                      AppLocalizations.of(context)?.select_a_certificate ??
                          'Select a certificate',
                  selectedItem: signatureState.selectedHsmCertificate ??
                      HsmCertificateEntity(
                        profileId: -1,
                        profileName: '',
                        password: false,
                        isOrgBased: false,
                      ),
                  items: signatureState.hsmCertificates ?? [],
                  onItemSelected: (hsmCertificate) {
                    print(hsmCertificate);

                    signatureViewModel.handleHsmCertificateSelection(
                      hsmCertificate,
                      context,
                    );
                  },
                  getDisplayText: (hsmCertificate) =>
                      hsmCertificate.profileName,
                  isDisabled: false,
                  onCustomTap: (signatureState.hsmCertificates ?? []).isEmpty
                      ? () {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const ErrorSnackbarWidget(
                                      message:
                                          'Certificate is not configured, please contact your administrator')
                                  .createSnackBar());
                        }
                      : null,
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        if (currentUser?.isLocationEnabled ?? false)
          Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.brandNeutral200),
                ),
                height: MediaQuery.of(context).size.height * 0.15,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //Location to be fixed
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
                            contentPadding:
                                const EdgeInsetsDirectional.symmetric(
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
                          onChanged: (location) {
                            signatureViewModel.updatelocation(location);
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
                        selectedItem: signatureState.signingReason ??
                            'I approve this document',
                        items: const [
                          'I approve this document',
                          'I have reviewed this document',
                          'I am the author of this document',
                          'I approve and eSign using Aadhaar',
                          'Other reason',
                        ],
                        onItemSelected: (reason) {
                          if (reason == 'Other reason') {
                            Future.delayed(const Duration(milliseconds: 100),
                                () {
                              openCustomBottomSheet(
                                context: context,
                                child: OtherReasonBottomsheet(
                                  onReasonSubmitted: (customReason) {
                                    signatureViewModel
                                        .updateSigningReason(customReason);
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
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        Flexible(
          child: SignatureTabContent(
            nameController: _nameController,
            isInitials: widget.isInitials,
          ),
        ),
        // if (signatureState.currentTabIndex == 1)
        //   const SizedBox(height: 96)
        // else
        const SizedBox(height: 12),
        SignatureActionButtons(
            nameController: _nameController,
            isBulkSign: widget.isBulkSign,
            flowType: widget.flowType,
            bulkWorkFlowDetails: widget.bulkWorkFlowDetails),
      ],
    );
  }
}

class InitialsWidget extends ESignatureWidget {
  const InitialsWidget({
    super.key,
    required Function(String?) onInitialsCreated,
    super.onCancel,
  }) : super(
          onSignatureCreated: onInitialsCreated,
          isInitials: true,
          flowType: FlowType.signingFlow,
        );
}
