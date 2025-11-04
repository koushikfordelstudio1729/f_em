import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/bulk_sign_widgets/bulk_sing_confirm_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SignatureActionButtons extends ConsumerWidget {
  final bool isBulkSign;
  final List<Map<String, dynamic>> bulkWorkFlowDetails;
  final FlowType flowType;
  const SignatureActionButtons({
    super.key,
    required this.nameController,
    this.buttonText,
    // this.onApply,
    this.isBulkSign = false,
    this.bulkWorkFlowDetails = const [],
    required this.flowType,
  });

  final TextEditingController nameController;
  final String? buttonText;
  // final Function(String?)? onApply;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final currentUser = ref.watch(authProvider).user;
    final signatureState = ref.watch(signatureProvider);
    final canApplySig = signatureViewModel.canApplySignature();
    final isLocationAndReasonFilledIfEnabled =
        (currentUser?.isLocationEnabled ?? false)
            ? (signatureState.location.isNotEmpty &&
                signatureState.signingReason.isNotEmpty)
            : true;
    final canApply = isLocationAndReasonFilledIfEnabled && canApplySig;
    final userSignatureViewModel = ref.read(userSignatureProvider.notifier);

    return Container(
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
                  signatureViewModel.resetSignature(nameController);
                  signatureViewModel.removeUploadedFile();
                }),
          ),
          const SizedBox(width: 16),
          if (!isBulkSign)
            Expanded(
              child: SolidButtonWidget(
                label: _getButtonLabel(signatureState.isInitials, context),
                onPressed: canApply
                    ? () => signatureViewModel.applySignature(context,
                            (base64Data) {
                          if (base64Data != null) {
                            if (signatureState.isInitials) {
                              // Store initials
                              signatureViewModel.storeInitials(base64Data);
                            } else {
                              // Store signature
                              userSignatureViewModel.addSignature(base64Data);
                              userSignatureViewModel.setVersionToESignature();
                            }

                            // Update document status
                            if (flowType == FlowType.initiationFlow) {
                              ref
                                  .read(documentPreviewPageProvider.notifier)
                                  .updateSignatureStatus(SigningStatus.signed);
                            } else if (flowType == FlowType.signingFlow) {
                              ref
                                  .read(documentSigningPageProvider.notifier)
                                  .updateSignatureStatus(SigningStatus.signed);
                            } else if (flowType == FlowType.templateFlow) {
                              ref
                                  .read(templatePageProvider.notifier)
                                  .updateSignatureStatus(SigningStatus.signed);
                            }

                            // // Call the custom onApply if provided
                            // if (onApply != null) {
                            //   onApply!(base64Data);
                            // }

                            print(signatureState.isInitials
                                ? 'Base64 Initials added: $base64Data'
                                : 'Base64 Signature added: $base64Data');
                          }
                        }, false)
                    : null,
              ),
            )
          else
            Expanded(
              child: SolidButtonWidget(
                isEnabled: canApply,
                label: 'Sign',
                onPressed: () {
                  String bulkSignSig = '';
                  signatureViewModel.applySignature(context, (base64Data) {
                    if (base64Data != null) {
                      if (signatureState.isInitials) {
                        // Store initials
                        signatureViewModel.storeInitials(base64Data);
                      } else {
                        // Store signature
                        userSignatureViewModel.addSignature(base64Data);
                        userSignatureViewModel.setVersionToESignature();
                      }

                      // if (onApply != null) {
                      //   onApply!(base64Data);
                      // }
                      bulkSignSig = base64Data;
                      showBottomSheet(bulkSignSig, context);

                      print(signatureState.isInitials
                          ? 'Base64 Initials added: $base64Data'
                          : 'Base64 Signature added: $base64Data');
                    }
                  }, isBulkSign);

                  //showBottomSheet("", context);
                },
              ),
            ),
        ],
      ),
    );
  }

  void showBottomSheet(String base64Data, BuildContext context) {
    openCustomBottomSheet(
        context: context,
        child: BulkSignConfirmWidget(
          signatureImage: base64Data,
          bulkWorkFlowDetails: bulkWorkFlowDetails,
        ));
  }

  String _getButtonLabel(bool isInitials, BuildContext context) {
    if (buttonText != null) return buttonText!;
    return isInitials
        ? (AppLocalizations.of(context)?.apply_initials ?? 'Apply Initials')
        : (AppLocalizations.of(context)?.apply_preview ?? 'Apply & preview');
  }
}
