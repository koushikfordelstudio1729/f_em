import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/providers/bulk_dsc_request_provider.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/comments_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BulkDscRequestPage extends ConsumerStatefulWidget {
  const BulkDscRequestPage({super.key});

  @override
  ConsumerState<BulkDscRequestPage> createState() => _BulkDscRequestPageState();
}

class _BulkDscRequestPageState extends ConsumerState<BulkDscRequestPage> {

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bulkDscRequestProvider);
    final authState = ref.read(authProvider.notifier);
    final viewModel = ref.read(bulkDscRequestProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const SizedBox(height: 16),
              H1Medium(text: 'Bulk DSC Request'),
              const SizedBox(height: 4),
              B3Medium(
                text:
                    "Please provide the following details to avail bulk Digital Signature Certificates (DSCs) at appealing prices.",
                color: AppColors.brandNeutral600,
              ),
              const SizedBox(height: 24),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Your Name*'),
                        const SizedBox(height: 8),
                        AlphabeticTextfieldWidget(
                          hintText: 'Enter your name',
                          initialText: state.name,
                          onTextChanged: viewModel.updateName,
                        ),
                        const SizedBox(height: 20),
                        _buildField(
                          label: 'Company*',
                          hint: 'Enter your company name',
                          initial: state.company,
                          onChanged: viewModel.updateCompany,
                        ),
                        TextfieldDropdown<String>(
                          label: 'Country*',
                          hintText: 'Select',
                          selectedItem: state.country ?? "",
                          items: viewModel.countryOptions,
                          onItemSelected: viewModel.updateCountry,
                          getDisplayText: (val) => val,
                        ),
                        const SizedBox(height: 16),
                        TextfieldDropdown<String>(
                          label: 'No. of Digital Signature*',
                          hintText: 'Select',
                          selectedItem: state.quantity ?? "",
                          items: viewModel.quantityOptions,
                          onItemSelected: viewModel.updateQuantity,
                          getDisplayText: (val) => val,
                        ),
                        const SizedBox(height: 20),
                        _buildLabel('Mobile*'),
                        const SizedBox(height: 8),
                        MobileTextFieldWidget(
                          initialText: state.mobile,
                          hintText: 'Enter your mobile number',
                          countryCode: state.countryCode,
                          onTextChanged: viewModel.updateMobile,
                        ),
                        const SizedBox(height: 20),
                        _buildLabel('Email*'),
                        const SizedBox(height: 8),
                        EmailTextFieldWidget(
                          hintText: 'Enter your email address',
                          initialText: state.email,
                          onTextChanged: viewModel.updateEmail,
                        ),
                        const SizedBox(height: 20),
                        CommentsTextFieldWidget(
                          label: 'Comments',
                          hintText: 'Add your comments here...',
                          initialText: state.comments,
                          onTextChanged: viewModel.updateComments,
                          maxLength: 200,
                          maxLines: 5,
                          minLines: 3,
                        ),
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
                    isEnabled: viewModel.isFormValid && !state.isSubmitting,
                    onPressed: state.isSubmitting
                        ? null
                        : () => viewModel.submit(context),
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

  Widget _buildField({
    required String label,
    required String initial,
    required ValueChanged<String> onChanged,
    String? hint,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B3Medium(text: label),
          const SizedBox(height: 8),
          AlphaNumericTextfieldWidget(
            initialText: initial,
            hintText: hint ?? label,
            isAllowedSpaces: true,
            onTextChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
