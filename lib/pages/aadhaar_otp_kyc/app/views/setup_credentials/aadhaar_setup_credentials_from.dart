import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/providers/aadhaar_otp_kyc_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/views/setup_credentials/setup_credentials_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/views/setup_credentials/setup_credentials_state.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/views/setup_credentials/widgets/setup_credentials_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SetupCredentialsPage extends ConsumerStatefulWidget {
  const SetupCredentialsPage({super.key});

  @override
  ConsumerState<SetupCredentialsPage> createState() =>
      _SetupCredentialsPageState();
}

class _SetupCredentialsPageState extends ConsumerState<SetupCredentialsPage> {
  bool _obscureText = true;

    @override
    void initState() {
      super.initState();
      Future.microtask(() {
        ref.read(aadharOtpSetupCredentialsProvider.notifier).init();
      });
    }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(aadharOtpSetupCredentialsProvider);
    final viewModel = ref.read(aadharOtpSetupCredentialsProvider.notifier);
    final parentViewModel = ref.read(aadhaarOtpKycProvider.notifier);

    final bool showPinMismatchError = state.setupPin.isNotEmpty &&
        state.confirmPin.isNotEmpty &&
        state.setupPin != state.confirmPin;

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    
    return Scaffold(
      // Prevent body from resizing when keyboard opens
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            // Add padding to account for keyboard
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height - 
                          MediaQuery.of(context).padding.top - 
                          MediaQuery.of(context).padding.bottom - 32,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => parentViewModel.goToPreviousStep(),
                      child: SvgPicture.asset(
                        AppIcons.leftArrowIcon,
                        width: 24.0,
                        height: 24.0,
                        colorFilter: const ColorFilter.mode(
                          AppColors.brandNeutral900,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    H1Medium(
                      text: "Setup credentials",
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        openCustomBottomSheet(
                            context: context, child: SetupCredentialsBottomsheet(state: state,));
                      },
                      child: CustomInfoCard(
                        items: [
                          const InfoItem(
                              label: 'Product', value: 'Class 3 - General 2 years'),
                          InfoItem(label: 'Application ID', value: state.applicationId),
                        ],
                        iconAsset: AppIcons.infoIcon,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const SizedBox(height: 20),
                    _buildPinField(viewModel.updateSetupPin, state),
                    const SizedBox(height: 20),
                    _buildConfirmPinField(
                        viewModel.updateConfirmPin, state, showPinMismatchError),
                    _buildDivider(),
                    _buildUsernameField(viewModel.updateSetupUsername, state),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: SolidButtonWidget(
                        onPressed: viewModel.handleSubmit,
                        label: "Submit",
                        isEnabled: viewModel.isValid(),
                        isLoading: state.isSubmitting,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const FooterWidget(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUsernameField(updateSetupUsername, SetupCredentialsState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            B3Medium(text: 'Desired username*'),
            const SizedBox(width: 10),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        AlphabeticTextfieldWidget(
          initialText: state.setupUsername,
          hintText: 'Enter desired username',
          onTextChanged: updateSetupUsername,
        ),
      ],
    );
  }

  Widget _buildDivider() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Container(
          height: 1,
          color: AppColors.brandNeutral200,
        ),
      );

  Widget _buildPinField(updateSetupPin, SetupCredentialsState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            B3Medium(text: 'Desired PIN*'),
            const SizedBox(width: 10),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 4),
        OtpInputField(
          initialOtp: state.setupPin,
          obscureText: _obscureText,
          onOtpChanged: updateSetupPin,
        ),
      ],
    );
  }

  Widget _buildConfirmPinField(
      updateConfirmPin, SetupCredentialsState state, bool isError) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: 'Confirm PIN*'),
        const SizedBox(height: 4),
        OtpInputField(
          initialOtp: state.confirmPin,
          obscureText: _obscureText,
          isError: isError,
          onOtpChanged: updateConfirmPin,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            if (isError)
              Expanded(
                child: B3Medium(
                  text: "PIN does not match",
                  color: AppColors.stateRed600,
                ),
              )
            else
              const Spacer(),
            GestureDetector(
              onTap: () => setState(() => _obscureText = !_obscureText),
              child: Row(
                children: [
                  B3Bold(
                    text: _obscureText ? "Show" : "Hide",
                    color: AppColors.brandPrimary600,
                  ),
                  const SizedBox(width: 4),
                  SvgPicture.asset(
                    _obscureText
                        ? AppIcons.eyeOpenedIconNew
                        : AppIcons.eyeClosedIconNew,
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(
                      AppColors.brandPrimary600,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}