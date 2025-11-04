// applicant_enrolment_step1_state.dart

class ApplicantEnrolmentStep1State {
  // Step 1: Applicant Information
  final String pan;
  final String fullName;
  final String organizationDepartment;
  final String employeeId;
  final String mobileNumber;
  final String emailId;
  final String dateOfBirth;
  final String gender;

  // UI State
  final bool showFullForm;

  // Validation states and error messages
  final bool isBasicPanValid;
  final bool isStep1Valid;
  final String? panErrorMessage;

  const ApplicantEnrolmentStep1State({
    this.pan = '',
    this.fullName = '',
    this.organizationDepartment = '',
    this.employeeId = '',
    this.mobileNumber = '',
    this.emailId = '',
    this.dateOfBirth = '',
    this.gender = '',
    this.showFullForm = false,
    this.isBasicPanValid = false,
    this.isStep1Valid = false,
    this.panErrorMessage,
  });

  ApplicantEnrolmentStep1State copyWith({
    String? pan,
    String? fullName,
    String? organizationDepartment,
    String? employeeId,
    String? mobileNumber,
    String? emailId,
    String? dateOfBirth,
    String? gender,
    bool? showFullForm,
    bool? isBasicPanValid,
    bool? isStep1Valid,
    String? panErrorMessage,
  }) {
    return ApplicantEnrolmentStep1State(
      pan: pan ?? this.pan,
      fullName: fullName ?? this.fullName,
      organizationDepartment:
          organizationDepartment ?? this.organizationDepartment,
      employeeId: employeeId ?? this.employeeId,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      emailId: emailId ?? this.emailId,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      showFullForm: showFullForm ?? this.showFullForm,
      isBasicPanValid: isBasicPanValid ?? this.isBasicPanValid,
      isStep1Valid: isStep1Valid ?? this.isStep1Valid,
      panErrorMessage: panErrorMessage ?? this.panErrorMessage,
    );
  }

  factory ApplicantEnrolmentStep1State.initial() {
    return const ApplicantEnrolmentStep1State();
  }

  // Validation helpers
  bool get isFullFormValid =>
      pan.trim().isNotEmpty &&
      (panErrorMessage == null || panErrorMessage == '') &&
      fullName.trim().isNotEmpty &&
      organizationDepartment.trim().isNotEmpty &&
      employeeId.trim().isNotEmpty &&
      mobileNumber.trim().length >= 10 &&
      emailId.trim().isNotEmpty &&
      dateOfBirth.trim().isNotEmpty &&
      gender.trim().isNotEmpty;

  bool get canProceedToPanForm =>
      pan.trim().length == 10 &&
      (panErrorMessage == null || panErrorMessage == '');

  // Get form data for submission
  Map<String, dynamic> getFormData() {
    return {
      'pan': pan,
      'fullName': fullName,
      'organizationDepartment': organizationDepartment,
      'employeeId': employeeId,
      'mobileNumber': mobileNumber,
      'emailId': emailId,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
    };
  }
}
