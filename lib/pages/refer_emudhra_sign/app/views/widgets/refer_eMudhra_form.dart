import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/providers/refer_eMudhra_sign_di.dart';
import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/views/widgets/customer_refer_successfully_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class ReferEmudhraForm extends ConsumerWidget {
  const ReferEmudhraForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(referEmudhraSignProvider);
    final viewModel = ref.read(referEmudhraSignProvider.notifier);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (state.showSuccessBottomSheet) {
        openCustomBottomSheet(
          context: context,
          child: CustomerReferSuccessfullyBottomsheet(
            onOkayPressed: () {
              viewModel.hideSuccessBottomSheet();
              viewModel.resetForm();
              context.pop();
              context.push('/refer-emudhra-page');
            },
          ),
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const SizedBox(height: 16),
              H1Medium(text: 'Refer customer'),
              const SizedBox(height: 4),

              // Form content
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Customer name*'),
                      const SizedBox(height: 8),
                      AlphabeticTextfieldWidget(
                        hintText: 'Enter name',
                        initialText: state.customerName ?? '',
                        onTextChanged: viewModel.updateCustomerName,
                      ),
                      if (state.nameError != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          state.nameError!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      _buildLabel('Email ID*'),
                      EmailTextFieldWidget(
                        onTextChanged: viewModel.updateEmail,
                        hintText: "Enter email ID",
                      ),
                      if (state.emailError != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          state.emailError!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      _buildLabel('Mobile*'),
                      const SizedBox(height: 8),
                      MobileTextFieldWidget(
                        initialText: state.mobileNumber ?? '',
                        hintText: 'Enter your mobile number',
                        countryCode: "+91",
                        onTextChanged: viewModel.updateMobile,
                      ),
                      if (state.mobileError != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          state.mobileError!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: SolidButtonWidget(
                  label: 'Submit',
                  isLoading: state.isSubmitting,
                  isEnabled: state.isFormValid && !state.isSubmitting,
                  onPressed: () async {
                    await viewModel.submitForm();
                  },
                  backgroundColor: AppColors.brandPrimary600,
                  labelColor: AppColors.brandPrimary50,
                ),
              ),
              const SizedBox(height: 16),
              const FooterWidget(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: SvgPicture.asset(
        AppIcons.leftArrowIcon,
        width: 24.0,
        height: 24.0,
        colorFilter: const ColorFilter.mode(
          AppColors.brandNeutral900,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return B3Medium(text: text, color: AppColors.brandNeutral900);
  }
}
