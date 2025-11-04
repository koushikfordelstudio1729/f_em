import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/providers/dsc_kyc_foreign_organisation_di.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/setup_credentials_step3/setup_credentials_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpVerificationFooter extends ConsumerWidget {
  const OtpVerificationFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rootViewModel = ref.watch(dscKycForeignOrganisationProvider.notifier);

    ref.watch(setupCredentialsProvider);
    final setupCredentialsViewModel =
        ref.read(setupCredentialsProvider.notifier);

    final isFormValid = setupCredentialsViewModel.isSetupCredentialsValid();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: "Cancel",
                  onPressed: () {
                    rootViewModel.resetToStepOne();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  label: "Proceed",
                  onPressed: isFormValid
                      ? () {
                          rootViewModel.goToNextStep();
                        }
                      : null,
                  isEnabled: isFormValid,
                  isLoading: false,
                  backgroundColor: isFormValid
                      ? AppColors.brandPrimary600
                      : AppColors.brandNeutral300,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const FooterWidget(),
        const SizedBox(height: 16),
      ],
    );
  }
}
