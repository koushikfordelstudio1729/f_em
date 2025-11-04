import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/password_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_password_state.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_password_viewmodel.dart';
import 'package:flutter/material.dart';

class SetDownloadPasswordContent extends StatelessWidget {
  final SetDownloadPasswordState state;
  final SetDownloadPasswordViewmodel viewmodel;

  const SetDownloadPasswordContent({
    super.key,
    required this.state,
    required this.viewmodel,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          _buildInfoBox(),
          const SizedBox(height: 24),
          _buildPasswordField(),
          const SizedBox(height: 24),
          _buildConfirmPasswordField(),
          if (!state.passwordsMatch && state.confirmPassword.isNotEmpty)
            _buildPasswordMismatchError(),
          if (state.error != null) _buildErrorMessage(),
        ],
      ),
    );
  }

  Widget _buildInfoBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: AppColors.brandSecondary50,
        shape: AppBorders.dashedBorder(
          dashWidth: 8.0,
          dashSpace: 6.0,
          strokeWidth: 1.0,
          color: AppColors.brandSecondary300,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: B4Medium(
        text: 'This password is to download the certificate.',
        color: AppColors.brandNeutral600,
      ),
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(
          text: 'Enter password*',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        PasswordTextFieldWidget(
          initialText: state.password,
          hintText: 'Enter password',
          showVisibilityToggle: true,
          enableValidation: true,
          onTextChanged: viewmodel.setPassword,
        ),
      ],
    );
  }

  Widget _buildConfirmPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(
          text: 'Re-enter password*',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        PasswordTextFieldWidget(
          initialText: state.confirmPassword,
          hintText: 'Re-enter password',
          showVisibilityToggle: true,
          enableValidation: false,
          onTextChanged: viewmodel.setConfirmPassword,
        ),
      ],
    );
  }

  Widget _buildPasswordMismatchError() {
    return const Padding(
      padding: EdgeInsets.only(top: 8),
      child: Text(
        'The passwords do not match',
        style: TextStyle(
          fontSize: 12,
          color: AppColors.stateRed600,
        ),
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        state.error!,
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.stateRed600,
        ),
      ),
    );
  }
}
