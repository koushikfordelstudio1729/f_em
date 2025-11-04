import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/document_signing_more_option_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DocumentSigningFooter extends ConsumerWidget {
  final int workFlowId;

  const DocumentSigningFooter({super.key, required this.workFlowId});

  void _handleMoreOptions(BuildContext context, int workflowid) {
    openCustomBottomSheet(
        context: context,
        child: DocumentSignedMoreOption(
          isSignatory: false,
          isDocLogs: true,
          workFlowId: workFlowId,
        ));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final documentSigningViewModel =
        ref.read(documentSigningPageProvider.notifier);
    final documentSigningState = ref.watch(documentSigningPageProvider);
    final userSignatureState = ref.watch(userSignatureProvider);
    final signatureState = ref.watch(signatureProvider);
    final signature = userSignatureState.base64Signatures.isNotEmpty
        ? userSignatureState.base64Signatures.last
        : '';
    final isV3orV2Enabled = userSignatureState.v2OrV3Enabled;
    final initials = signatureState.userInitials;
    print('UserSignatureState: ${userSignatureState.base64Signatures}');

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.brandNeutral200)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButtonWidget(
              label: 'More options',
              onPressed: () => _handleMoreOptions(context, workFlowId),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SolidButtonWidget(
              isLoading: documentSigningState.isLoading,
              isEnabled: !documentSigningState.isLoading,
              label: documentSigningState.isReviewer ? 'Finish' : 'Finish',
              onPressed: documentSigningViewModel.isFinishSigningEnabled(
                      signature, isV3orV2Enabled, initials)
                  ? () {
                      if (documentSigningState.isReviewer) {
                        documentSigningViewModel.handleFinishReviewingClick(
                            context, ref);
                      } else {
                        // Directly execute finishSigning instead of showing a bottom sheet
                        documentSigningViewModel.finishSigning(
                          context,
                          ref,
                          signature,
                        );
                      }
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
