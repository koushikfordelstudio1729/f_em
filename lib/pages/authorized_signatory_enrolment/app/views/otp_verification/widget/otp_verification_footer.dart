import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/providers/authorized_signatory_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/otp_verification/otp_verification_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpVerificationFooter extends ConsumerWidget {
  const OtpVerificationFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final organizationViewModel =
        ref.read(authorizedSignatoryProvider.notifier);

    // Watch the OTP verification state instead of authorized signatory state
    final otpState = ref.watch(otpVerificationStateProvider);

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
                    organizationViewModel.resetToStepOne();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  label: "Proceed",
                  onPressed: otpState.isFormValid
                      ? () {
                          organizationViewModel.goToNextStep();
                        }
                      : null,
                  isEnabled: otpState.isFormValid,
                  isLoading: otpState.isLoading,
                  backgroundColor: otpState.isFormValid
                      ? AppColors.brandPrimary600
                      : AppColors.brandNeutral300,
                ),
              )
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


// import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
// import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
// import 'package:em_signer_flutter/commons/components/footer/footer.dart';
// import 'package:em_signer_flutter/commons/constants/app_colors.dart';
// import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/providers/authorized_signatory_di.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class OtpVerificationFooter extends ConsumerWidget {
//   const OtpVerificationFooter({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final organizationViewModel =
//         ref.read(authorizedSignatoryProvider.notifier);
//     final otpState = ref.watch(authorizedSignatoryProvider);

//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//           child: Row(
//             children: [
//               Expanded(
//                 child: OutlinedButtonWidget(
//                   label: "Cancel",
//                   onPressed: () {
//                     organizationViewModel.resetToStepOne();
//                   },
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: SolidButtonWidget(
//                   label: "Proceed",
//                   onPressed: otpState.isFormValid
//                       ? () {
//                           organizationViewModel.goToNextStep();
//                         }
//                       : null,
//                   isEnabled: otpState.isFormValid,
//                   isLoading: otpState.isLoading,
//                   backgroundColor: otpState.isFormValid
//                       ? AppColors.brandPrimary600
//                       : AppColors.brandNeutral300,
//                 ),
//               )
//             ],
//           ),
//         ),
//         const SizedBox(height: 12),
//         const FooterWidget(),
//         const SizedBox(height: 16),
//       ],
//     );
//   }
// }
