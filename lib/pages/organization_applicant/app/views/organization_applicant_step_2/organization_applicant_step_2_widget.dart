import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_step_2/organization_applicant_step_2_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class OrganizationApplicantStepTwoWidget extends ConsumerWidget {
  const OrganizationApplicantStepTwoWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(organizationApplicantStepTwoProvider);
    final viewModel = ref.read(organizationApplicantStepTwoProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    B1Medium(
                        text: 'KYC PIN details',
                        color: AppColors.brandNeutral900),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        B4Medium(
                            text: 'Enter KYC PIN*',
                            color: AppColors.brandNeutral900),
                        const SizedBox(width: 4),
                        SvgPicture.asset(AppIcons.infoIcon,
                            height: 16, width: 16),
                      ],
                    ),
                    const SizedBox(height: 4),
                    OtpInputField(
                      otpLength: 4,
                      initialOtp: state.pin,
                      onOtpChanged: (value) {
                        viewModel.updatePin(value);
                      },
                      obscureText: state.obscurePin,
                      isError: state.pinError.isNotEmpty,
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: viewModel.toggleObscurePin,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          state.pinError.isNotEmpty
                              ? B4Regular(
                                  text: state.pinError,
                                  color: AppColors.error,
                                )
                              : const SizedBox.shrink(),
                          Row(
                            children: [
                              B4Medium(
                                text: !state.obscurePin ? 'Hide' : 'Show',
                                color: AppColors.brandPrimary600,
                              ),
                              const SizedBox(width: 4),
                              SvgPicture.asset(
                                !state.obscurePin
                                    ? AppIcons.eyeClosedIconNew
                                    : AppIcons.eyeOpenedIconNew,
                                width: 16,
                                height: 16,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                width: double.infinity,
                child: SolidButtonWidget(
                    isEnabled: state.pin.length == 4,
                    isLoading: state.isSubmiting,
                    label: 'Submit',
                    onPressed: viewModel.submitPin),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PinBox extends StatelessWidget {
  final int index;
  final String value;
  final bool obscure;
  final ValueChanged<String> onChanged;

  const _PinBox({
    required this.index,
    required this.value,
    required this.obscure,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 63,
      child: TextField(
        maxLength: 1,
        obscureText: obscure,
        obscuringCharacter: '*',
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 18),
        onChanged: onChanged,
        decoration: InputDecoration(
          counterText: '',
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: AppColors.brandPrimary600),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
