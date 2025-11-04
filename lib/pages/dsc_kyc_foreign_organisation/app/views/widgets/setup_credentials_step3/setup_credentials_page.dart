import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/setup_credentials_step3/setup_credentials_provider.dart';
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
  Widget build(BuildContext context) {
    final state = ref.watch(setupCredentialsProvider);
    final viewModel = ref.watch(setupCredentialsProvider.notifier);

    final bool showPinMismatchError = state.setupPin.isNotEmpty &&
        state.confirmPin.isNotEmpty &&
        state.setupPin != state.confirmPin;

    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    B3Medium(text: 'Desired username*'),
                    const SizedBox(width: 10),
                    SvgPicture.asset(
                      AppIcons.infoIcon,
                      width: 16.0,
                      height: 16.0,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandNeutral900,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                AlphabeticTextfieldWidget(
                  initialText: state.setupUsername,
                  hintText: 'Enter desired username',
                  onTextChanged: (text) {
                    viewModel.updateSetupUsername(text);
                  },
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  height: 1.0,
                  color: AppColors.brandNeutral200,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    B3Medium(text: 'Desired PIN*'),
                    const SizedBox(width: 10),
                    SvgPicture.asset(
                      AppIcons.infoIcon,
                      width: 16.0,
                      height: 16.0,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandNeutral900,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                OtpInputField(
                  initialOtp: state.setupPin,
                  obscureText: _obscureText,
                  onOtpChanged: (value) {
                    viewModel.updateSetupPin(value);
                  },
                ),
                const SizedBox(height: 24),
                B3Medium(text: 'Confirm PIN*'),
                const SizedBox(height: 4),
                OtpInputField(
                  initialOtp: state.confirmPin,
                  obscureText: _obscureText,
                  isError: showPinMismatchError,
                  onOtpChanged: (value) {
                    viewModel.updateConfirmPin(value);
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (showPinMismatchError)
                      Expanded(
                        child: B3Medium(
                          text: "PIN does not match",
                          color: AppColors.stateRed600,
                        ),
                      )
                    else
                      const Expanded(child: SizedBox()),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                      child: Row(children: [
                        B3Bold(
                          text: _obscureText ? "Show" : "Hide",
                          color: AppColors.brandPrimary600,
                        ),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          _obscureText
                              ? AppIcons.eyeOpenedIconNew
                              : AppIcons.eyeClosedIconNew,
                          width: 20.0,
                          height: 20.0,
                          colorFilter: const ColorFilter.mode(
                            AppColors.brandPrimary600,
                            BlendMode.srcIn,
                          ),
                        ),
                      ]),
                    )
                  ],
                )
              ],
            )),
      ),
    );
  }
}
