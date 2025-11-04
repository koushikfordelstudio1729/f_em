// applicant_enrolment_step1_viewmodel.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'applicant_enrolment_step1_state.dart';

class ApplicantEnrolmentStep1ViewModel
    extends StateNotifier<ApplicantEnrolmentStep1State> {
  ApplicantEnrolmentStep1ViewModel()
      : super(ApplicantEnrolmentStep1State.initial());

  // PAN methods
  void setPan(String pan) {
    final panErrorMessage = _validatePanFormat(pan);
    final isBasicPanValid = _validateBasicPan(pan, panErrorMessage);

    state = state.copyWith(
      pan: pan,
      panErrorMessage: panErrorMessage,
      isBasicPanValid: isBasicPanValid,
      isStep1Valid:
          _validateCompleteStep1(pan: pan, panErrorMessage: panErrorMessage),
    );
  }

  String? _validatePanFormat(String pan) {
    if (pan.isEmpty) {
      return null; // No error for empty field
    }

    if (pan.length < 10) {
      return null; // No error while typing
    }

    final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    if (pan.length == 10) {
      if (panRegex.hasMatch(pan)) {
        return "";
      } else {
        return 'Please enter a valid PAN number (e.g., ABCDE1234F)';
      }
    }
    return null;
  }

  bool _validateBasicPan(String pan, String? panErrorMessage) {
    return pan.trim().length == 10 &&
        (panErrorMessage == null || panErrorMessage == '');
  }

  // Form expansion
  void showFullForm() {
    state = state.copyWith(showFullForm: true);
  }

  void hideFullForm() {
    state = state.copyWith(
      showFullForm: false,
      // Optionally clear full form data when hiding
      fullName: '',
      organizationDepartment: '',
      employeeId: '',
      mobileNumber: '',
      emailId: '',
      dateOfBirth: '',
      gender: '',
      isStep1Valid: false,
    );
  }

  // Full form field methods
  void setFullName(String fullName) {
    state = state.copyWith(
      fullName: fullName,
      isStep1Valid: _validateCompleteStep1(fullName: fullName),
    );
  }

  void setOrganizationDepartment(String organizationDepartment) {
    state = state.copyWith(
      organizationDepartment: organizationDepartment,
      isStep1Valid: _validateCompleteStep1(
          organizationDepartment: organizationDepartment),
    );
  }

  void setEmployeeId(String employeeId) {
    state = state.copyWith(
      employeeId: employeeId,
      isStep1Valid: _validateCompleteStep1(employeeId: employeeId),
    );
  }

  void setMobileNumber(String mobileNumber) {
    state = state.copyWith(
      mobileNumber: mobileNumber,
      isStep1Valid: _validateCompleteStep1(mobileNumber: mobileNumber),
    );
  }

  void setEmailId(String emailId) {
    state = state.copyWith(
      emailId: emailId,
      isStep1Valid: _validateCompleteStep1(emailId: emailId),
    );
  }

  void setDateOfBirth(String dateOfBirth) {
    state = state.copyWith(
      dateOfBirth: dateOfBirth,
      isStep1Valid: _validateCompleteStep1(dateOfBirth: dateOfBirth),
    );
  }

  void setGender(String gender) {
    state = state.copyWith(
      gender: gender,
      isStep1Valid: _validateCompleteStep1(gender: gender),
    );
  }

  // Validation helper for complete step 1
  bool _validateCompleteStep1({
    String? pan,
    String? panErrorMessage,
    String? fullName,
    String? organizationDepartment,
    String? employeeId,
    String? mobileNumber,
    String? emailId,
    String? dateOfBirth,
    String? gender,
  }) {
    final currentState = state;
    final panValue = pan ?? currentState.pan;
    final panError = panErrorMessage ?? currentState.panErrorMessage;
    final fullNameValue = fullName ?? currentState.fullName;
    final orgValue =
        organizationDepartment ?? currentState.organizationDepartment;
    final empIdValue = employeeId ?? currentState.employeeId;
    final mobileValue = mobileNumber ?? currentState.mobileNumber;
    final emailValue = emailId ?? currentState.emailId;
    final dobValue = dateOfBirth ?? currentState.dateOfBirth;
    final genderValue = gender ?? currentState.gender;

    return panValue.trim().isNotEmpty &&
        (panError == null || panError == '') &&
        fullNameValue.trim().isNotEmpty &&
        orgValue.trim().isNotEmpty &&
        empIdValue.trim().isNotEmpty &&
        mobileValue.trim().length >= 10 &&
        emailValue.trim().isNotEmpty &&
        dobValue.trim().isNotEmpty &&
        genderValue.trim().isNotEmpty;
  }

  // Utility methods
  bool canProceedFromPan() {
    return state.isBasicPanValid;
  }

  bool canProceedFromFullForm() {
    return state.isStep1Valid;
  }

  // Form reset
  void resetForm() {
    state = ApplicantEnrolmentStep1State.initial();
  }

  void resetToBasicForm() {
    state = state.copyWith(
      showFullForm: false,
      fullName: '',
      organizationDepartment: '',
      employeeId: '',
      mobileNumber: '',
      emailId: '',
      dateOfBirth: '',
      gender: '',
      isStep1Valid: false,
    );
  }

  // Additional validation methods for specific fields
  bool validateEmail(String email) {
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegex.hasMatch(email);
  }

  bool validateMobileNumber(String mobile) {
    final mobileRegex = RegExp(r'^[6-9]\d{9}$');
    return mobileRegex.hasMatch(mobile);
  }

  // Get validation status for UI
  bool get isPanValid =>
      state.pan.length == 10 && state.panErrorMessage == null;
  bool get isBasicFormValid => state.isBasicPanValid;
  bool get isFullFormValid => state.isStep1Valid;
}
