import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/providers/authorized_signatory_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/email_verification_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/widget/terms_policy_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EmailVerificationFooter extends ConsumerWidget {
  const EmailVerificationFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(authorizedSignatoryProvider.notifier);
    final state = ref.watch(emailVerificationStateProvider);

    // Determine if the button should be enabled
    bool isButtonEnabled =
        state.isEmailValid && (state.showOtp ? state.isOtpFilled : true);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          const TermsPolicyWidget(),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              labelColor: AppColors.brandPrimary50,
              backgroundColor: AppColors.brandPrimary600,
              label: state.showOtp ? 'Authenticate & proceed' : 'Get OTP',
              onPressed: isButtonEnabled
                  ? () {
                      if (state.showOtp) {
                        viewModel.goToNextStep();
                      } else {
                        ref
                            .read(emailVerificationStateProvider.notifier)
                            .getOtp();
                      }
                    }
                  : null, // Disable button if not enabled
              isLoading: false,
              isEnabled: isButtonEnabled, // Pass the calculated isEnabled value
            ),
          ),
          const SizedBox(height: 16),
          const FooterWidget(),
        ],
      ),
    );
  }
}
