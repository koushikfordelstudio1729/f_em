import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/providers/organization_applicant_provider.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_download_certificate/organization_applicant_download_certificate_provider.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_download_certificate/widgets/downlaod_certificate_notice_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrganizationApplicantDownloadCertificateFormWidget
    extends ConsumerWidget {
  const OrganizationApplicantDownloadCertificateFormWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel =
        ref.read(organizationApplicantDownloadCertificateProvider.notifier);
    final state = ref.watch(organizationApplicantDownloadCertificateProvider);

    final parentViewmodel = ref.read(organizationApplicantProvider.notifier);

    if (state.isNoticeShown) {
      return DownloadCertificateNoticeWidget(
        onPressed: viewModel.onUnderstand,
        onBack: parentViewmodel.goToPreviousStep,
      );
    }
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                // Scrollable content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHeader(
                                context, parentViewmodel.goToPreviousStep),
                            const SizedBox(height: 24),
                            _buildCertificateCard(),
                            const SizedBox(height: 24),
                            _buildInputField(
                              'Application number*',
                              viewModel.onApplicationNumberChanged,
                              state.applicaitonNumber,
                            ),
                            const SizedBox(height: 16),
                            _buildInputField(
                              'Password*',
                              viewModel.onPasswordChanged,
                              state.password,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  onTap: viewModel.handleResendCode,
                                  child: B3Medium(
                                    text: "Resend OTP",
                                    color: AppColors.brandPrimary600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                                height:
                                    16), // Add some spacing above the footer
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // Fixed footer
                Padding(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 12,
                  ),
                  child: _buildProceedButton(ref),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, onback) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onback,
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
        H1Medium(text: "Download certificate"),
        const SizedBox(height: 4),
        B3Medium(
          text:
              'Please enter the application number & password\nsent to your registered mobile number',
          color: AppColors.brandNeutral600,
        ),
      ],
    );
  }

  Widget _buildCertificateCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.brandNeutral100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            AppIcons.downloadIcon,
            height: 24,
            width: 24,
            colorFilter: const ColorFilter.mode(
                AppColors.brandPrimary700, BlendMode.srcIn),
          ),
          const SizedBox(width: 12),
          B3Bold(
            text: 'DSC Application Form',
            color: AppColors.brandNeutral900,
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, onChanged, initialText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            B3Medium(text: label, color: AppColors.brandNeutral900),
            const SizedBox(width: 4),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        NumericTextfieldWidget(
          initialText: initialText,
          onTextChanged: onChanged,
          hintText: 'Enter number',
        ),
      ],
    );
  }

  Widget _buildProceedButton(WidgetRef ref) {
    final viewModel =
        ref.read(organizationApplicantDownloadCertificateProvider.notifier);
    final state = ref.watch(organizationApplicantDownloadCertificateProvider);
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Center(
              child: B3Medium(
                text:
                    'Protected by reCAPTCHA and the Google Privacy\nPolicy and Terms of Service apply.',
                color: AppColors.brandNeutral500,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'Proceed',
              onPressed: viewModel.handleProceed,
              isEnabled: viewModel.isValidForm,
              isLoading: state.isLoading,
            ),
          ),
        ],
      ),
    );
  }
}
