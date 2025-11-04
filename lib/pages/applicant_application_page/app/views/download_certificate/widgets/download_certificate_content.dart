import 'package:em_signer_flutter/commons/components/button/app/views/text_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/password_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_state.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_viewmodel.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/widgets/kyc_application_coustom_buttomSheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DownloadCertificateContent extends StatelessWidget {
  final DownloadCertificateState state;
  final DownloadCertificateViewmodel viewmodel;

  const DownloadCertificateContent({
    super.key,
    required this.state,
    required this.viewmodel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        _buildCertificateCard(context),
        const SizedBox(height: 24),
        _buildPasswordSection(context),
        const SizedBox(height: 8),
        _buildForgotPasswordButton(context),
        if (state.error != null) _buildErrorMessage(),
      ],
    );
  }

  Widget _buildCertificateCard(BuildContext context) {
    return GestureDetector(
      onTap: () => _showDownloadSuccessBottomSheet(context),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: AppColors.brandNeutral100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              AppIcons.downloadIcon,
              color: AppColors.brandPrimary700,
              height: 24,
              width: 24,
            ),
            const SizedBox(width: 12),
            B3Bold(
              text: state.certificate?.fileName ?? "Dsc Application Form",
              color: AppColors.brandNeutral900,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            H3Medium(
              text: 'Password*',
              color: AppColors.brandNeutral900,
            ),
            const SizedBox(width: 8),
            SvgPicture.asset(
              AppIcons.infoIcon,
              height: 16,
              width: 16,
            ),
          ],
        ),
        const SizedBox(height: 8),
        PasswordTextFieldWidget(
          initialText: state.password,
          onTextChanged: viewmodel.setPassword,
          hintText: "Enter password",
        ),
      ],
    );
  }

  Widget _buildForgotPasswordButton(BuildContext context) {
    return TextButtonWidget(
      label: 'Forgot password?',
      onPressed: () => _showForgotPasswordBottomSheet(context),
      labelColor: AppColors.brandPrimary700,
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

  void _showDownloadSuccessBottomSheet(BuildContext context) {
    openCustomBottomSheet(
      context: context,
      child: KycApplicationCoustomButtomsheet(
        imageAsset: AppImages.iconParkSuccess,
        title: 'DSC certificate downloaded\nsuccessfully on this mobile!',
        buttonLabel: 'Okay',
        onButtonPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showForgotPasswordBottomSheet(BuildContext context) {
    // First call the viewmodel method
    viewmodel.handleForgotPassword();

    // Then show the bottom sheet
    openCustomBottomSheet(
      context: context,
      child: KycApplicationCoustomButtomsheet(
        imageAsset: AppImages.checkEmailAuto,
        title: 'Check your mail',
        description: 'Instructions to your change password\nhave been sent to ',
        highlightedText: 'rajiv.k@emudhra.com',
        buttonLabel: 'Okay',
        onButtonPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
