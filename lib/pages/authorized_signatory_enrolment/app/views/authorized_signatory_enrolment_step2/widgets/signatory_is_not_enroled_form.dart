import 'package:em_signer_flutter/commons/components/radio_button/custom_radio_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/date_picker_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step2/authorized_signatory_enrolment_step2_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignatoryIsNotEnroledForm extends ConsumerWidget {
  const SignatoryIsNotEnroledForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authorizedDetailsStep2Provider);
    final viewModel = ref.read(authorizedDetailsStep2Provider.notifier);
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: ShapeDecoration(
              color: const Color(0xFFFFF6F1),
              shape: DashedBorder(
                color: const Color(0xFFFDAB7A),
                dashWidth: 5,
                dashSpace: 6,
                strokeWidth: 1,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: B4Medium(
                    text:
                        'The Signatory is not enroled with this organisation. Please enter the below details to enrol.',
                    color: AppColors.brandNeutral900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              B3Medium(text: 'Full name*', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          AlphaNumericTextfieldWidget(
            hintText: 'Enter full name',
            onTextChanged: (val) => {
              viewModel.updateFullName(val),
            },
            initialText: state.fullName ?? '',
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              B3Medium(text: 'Employee ID*', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          AlphaNumericTextfieldWidget(
            hintText: 'Enter employee ID',
            onTextChanged: (val) => {
              viewModel.updateEmployeeId(val),
            },
            initialText: state.employeeId ?? '',
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.grey, thickness: 0.5),
          const SizedBox(height: 20),
          Row(
            children: [
              B3Medium(
                  text: 'Organisation unit/ department*',
                  color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          AlphaNumericTextfieldWidget(
            hintText: 'Enter organisation unit/ department',
            onTextChanged: (val) => {
              viewModel.updateOrganizationUnit(val),
            },
            initialText: state.organizationUnit ?? '',
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              B3Medium(text: 'Mobile number', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          MobileTextFieldWidget(
            countryCode: '+91',
            initialText: state.mobileNumber ?? '',
            onTextChanged: (val) => {
              viewModel.updateMobileNumber(val),
            },
            hintText: 'Enter mobile number',
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              B3Medium(text: 'Email address', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          EmailTextFieldWidget(
            hintText: 'Enter email address',
            onTextChanged: (val) => {
              viewModel.updateEmailAddress(val),
            },
            initialText: state.emailAddress ?? '',
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              B3Medium(
                  text: 'Date of birth*', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          DatePickerTextField(
            hintText: 'select date',
            dateFormat: 'dd MMM yyyy',
            initialText: state.dateOfBirth,
            onTextChanged: (val) => {
              viewModel.updateDateOfBirth(val),
            },
          ),
          const SizedBox(height: 20),
          CustomRadioGroupWidget<String>(
            title: 'Gender',
            isRequired: true,
            groupValue: state.gender,
            onChanged: (val) => viewModel.updateGender(val),
            infoIcon:
                SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            options: const [
              RadioOption(value: 'Male', label: 'Male'),
              RadioOption(value: 'Female', label: 'Female'),
              RadioOption(value: 'Others', label: 'Others'),
            ],
          ),
        ],
      ),
    );
  }
}
