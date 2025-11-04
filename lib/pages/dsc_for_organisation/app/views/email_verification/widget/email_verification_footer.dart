import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/email_verification/widget/terms_policy_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/email_verification/email_verification_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/providers/organization_details_di.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';

class EmailVerificationFooter extends ConsumerWidget {
  const EmailVerificationFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(organizationDetailsProvider.notifier);
    final state = ref.watch(emailVerificationStateProvider);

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
                  : null, 
              isLoading: false,
              isEnabled: isButtonEnabled, 
            ),
          ),
          const SizedBox(height: 16),
          const FooterWidget(),
        ],
      ),
    );
  }
}
