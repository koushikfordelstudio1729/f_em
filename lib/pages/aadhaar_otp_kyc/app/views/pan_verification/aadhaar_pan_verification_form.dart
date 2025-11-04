import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/date_picker_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/pan_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/providers/aadhaar_otp_kyc_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/views/aadhaar_number_form/aadhaar_number_form_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import 'pan_verification_provider.dart';

class PanVerificationForm extends ConsumerWidget {
  const PanVerificationForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(panVerificationProvider);
    final viewModel = ref.read(panVerificationProvider.notifier);
    final parentViewModel = ref.read(aadhaarOtpKycProvider.notifier);
    final aadhaarState = ref.watch(aadhaarNumberFormProvider);

    return Scaffold(
      // Keep this to prevent automatic resizing
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            // Fixed header section
            Padding(
              padding: const EdgeInsets.all(16.0),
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
                  H1Medium(text: "PAN & DOB"),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      B3Medium(text: "84119 87231  |  rajiv.k@emudhra.com"),
                      const SizedBox(width: 20),
                      SvgPicture.asset(AppIcons.editIcon, width: 24, height: 24),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      B3Medium(text: "Name"),
                      B3Medium(text: "Rajiv S. Kakati"),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      B3Medium(text: "Aadhaar number/VID"),
                      B3Medium(
                        text: "XX09 XX89 XX89",
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Divider(thickness: 1, color: Colors.grey[300], height: 20),
                ],
              ),
            ),
            // Scrollable content section
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    B3Medium(text: "PAN*"),
                    const SizedBox(height: 8),
                    PanTextFieldWidget(
                      onTextChanged: viewModel.updatePanNumber,
                      hintText: "Enter PAN number here",
                    ),
                    const SizedBox(height: 24),
                    B3Medium(text: "DOB*"),
                    const SizedBox(height: 8),
                    DatePickerTextField(
                      hintText: 'dd/mm/yyyy',
                      dateFormat: 'dd/mm/yyyy',
                      onTextChanged: viewModel.updateDob,
                    ),
                    const SizedBox(height: 24),
                    B3Medium(text: "What name do you want on the DSC?"),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Radio<String>(
                          value: 'Aadhaar',
                          groupValue: state.selectedName,
                          onChanged: (value) => viewModel.selectName(value!),
                        ),
                        B3Regular(text: "Name as on Aadhaar"),
                      ],
                    ),
                    Row(
                      children: [
                        Radio<String>(
                          value: 'PAN',
                          groupValue: state.selectedName,
                          onChanged: (value) => viewModel.selectName(value!),
                        ),
                        B3Regular(text: "Name as on PAN"),
                      ],
                    ),
                    const SizedBox(height: 24), // Reduced spacing
                  ],
                ),
              ),
            ),
            // Fixed bottom section with button and footer
            Container(
              padding: EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
                top: 8.0,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(
                    color: Colors.grey[300]!,
                    width: 1.0,
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: SolidButtonWidget(
                      label: "Submit",
                      isEnabled: viewModel.isFormValid(),
                      onPressed: viewModel.handleSubmit,
                      isLoading: state.isSubmitting,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const FooterWidget(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}