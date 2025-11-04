import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/providers/aadhar_ekyc_offline_xml_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/mobile_verification/mobile_verification_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/setup_credentials/setup_credentials_provider.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/email_verification/widget/terms_policy_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DscCtaWidget extends ConsumerWidget {
  const DscCtaWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(aadharEkycOfflineXmlProvider.notifier);
    final state = ref.watch(aadharEkycOfflineXmlProvider);
    ref.watch(setupCredentialsProvider);
    final mobileVerificationState = ref.watch(mobileVerificationProvider);
    final mobileVerificationVm = ref.watch(mobileVerificationProvider.notifier);

    getButtonLabel() {
      switch (state.currentStep) {
        case 1:
          return 'Proceed';
        case 2:
          return mobileVerificationState.isMobileField ? 'Get OTP' : 'Submit';
        case 3:
        default:
          return 'I understand';
      }
    }

    getButtonMethod() {
      switch (state.currentStep) {
        case 1:
          return viewModel.goToNextStep;
        case 2:
          return mobileVerificationState.isMobileField
              ? mobileVerificationVm.toggleIsMobileField
              : viewModel.goToNextStep;
        case 3:
          return viewModel.openVideoConsentBottomSheet;
        default:
          return null;
      }
    }

    return Container(
      decoration: const BoxDecoration(color: AppColors.white),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.currentStep == 2) ...[
            const TermsPolicyWidget(),
            const SizedBox(height: 16),
          ],
          Row(
            children: [
              if (state.currentStep == 1) ...[
                Expanded(
                  child: OutlinedButtonWidget(
                    label: AppLocalizations.of(context)?.go_back ?? 'Go back',
                    onPressed: () {
                      viewModel.goToPreviousStep();
                    },
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: SolidButtonWidget(
                  isLoading: state.isLoading,
                  label: getButtonLabel(),
                  onPressed: viewModel.isCurrentStepValid()
                      ? () async {
                          final method = getButtonMethod();
                          if (method != null) {
                            method(); // Actually call the method
                          }
                        }
                      : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              '© eMudhra All Rights Reserved',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          )
        ],
      ),
    );
  }
}
