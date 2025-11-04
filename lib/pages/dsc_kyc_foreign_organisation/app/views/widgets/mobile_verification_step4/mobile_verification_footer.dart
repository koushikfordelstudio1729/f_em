import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/providers/dsc_kyc_foreign_organisation_di.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/mobile_verification_step4/mobile_verification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MobileVerificationFooter extends ConsumerWidget {
  const MobileVerificationFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(mobileVerificationProvider);
    final viewModel = ref.read(mobileVerificationProvider.notifier);
    final rootViewModel = ref.read(dscKycForeignOrganisationProvider.notifier);

    final isValid = viewModel.isMobileVerificationValid();

    String buttonLabel;
    if (state.isMobileField) {
      buttonLabel = 'Get OTP';
    } else {
      buttonLabel = 'Submit';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: buttonLabel,
              isEnabled: isValid,
              isLoading: false,
              backgroundColor: isValid
                  ? AppColors.brandPrimary600
                  : AppColors.brandNeutral300,
              labelColor: AppColors.brandPrimary50,
              onPressed: isValid
                  ? () {
                      if (state.isMobileField) {
                        viewModel.toggleIsMobileField();
                      } else {
                        rootViewModel.goToNextStep();
                      }
                    }
                  : null,
            ),
          ),
          const SizedBox(height: 16),
          const FooterWidget(),
        ],
      ),
    );
  }
}
