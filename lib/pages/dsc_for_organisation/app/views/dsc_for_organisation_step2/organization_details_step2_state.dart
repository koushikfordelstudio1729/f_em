class OrganizationDetailsStep2State {
  final bool isLoading;
  final String? pan;
  final String? fullName;
  final String? employeeId;
  final String? organizationUnit;
  final String? mobileNumber;
  final String? emailAddress;
  final String? dateOfBirth;
  final String? gender;
  final int currentStep;
  final bool showAdditionalFields;
  final bool isFormValid;

  OrganizationDetailsStep2State({
    required this.isLoading,
    this.pan,
    this.fullName,
    this.employeeId,
    this.organizationUnit,
    this.mobileNumber,
    this.emailAddress,
    this.dateOfBirth,
    this.gender,
    this.currentStep = 1,
    this.showAdditionalFields = false,
    this.isFormValid = false,
  });

  factory OrganizationDetailsStep2State.initial() {
    return OrganizationDetailsStep2State(
      isLoading: false,
      pan: null,
      fullName: null,
      employeeId: null,
      organizationUnit: null,
      mobileNumber: null,
      emailAddress: null,
      dateOfBirth: null,
      gender: null,
      currentStep: 1,
      showAdditionalFields: false,
      isFormValid: false,
    );
  }

  OrganizationDetailsStep2State copyWith({
    bool? isLoading,
    String? pan,
    String? fullName,
    String? employeeId,
    String? organizationUnit,
    String? mobileNumber,
    String? emailAddress,
    String? dateOfBirth,
    String? gender,
    int? currentStep,
    bool? showAdditionalFields,
    bool? isFormValid,
  }) {
    return OrganizationDetailsStep2State(
      isLoading: isLoading ?? this.isLoading,
      pan: pan ?? this.pan,
      fullName: fullName ?? this.fullName,
      employeeId: employeeId ?? this.employeeId,
      organizationUnit: organizationUnit ?? this.organizationUnit,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      emailAddress: emailAddress ?? this.emailAddress,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      currentStep: currentStep ?? this.currentStep,
      showAdditionalFields: showAdditionalFields ?? this.showAdditionalFields,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }
}
