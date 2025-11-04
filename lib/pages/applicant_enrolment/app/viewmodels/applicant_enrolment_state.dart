class ApplicantEnrolmentState {
  final int currentStep;

  // Step 1 data required globally (for display in Step 3 or submission)
  final String pan;
  final String fullName;
  final String organizationDepartment;
  final String employeeId;
  final String mobileNumber;
  final String emailId;
  final String dateOfBirth;
  final String gender;

  // Step 3 data
  final String username;
  final String pin;

  const ApplicantEnrolmentState({
    this.currentStep = 1,
    this.pan = '',
    this.fullName = '',
    this.organizationDepartment = '',
    this.employeeId = '',
    this.mobileNumber = '',
    this.emailId = '',
    this.dateOfBirth = '',
    this.gender = '',
    this.username = '',
    this.pin = '',
  });

  ApplicantEnrolmentState copyWith({
    int? currentStep,
    String? pan,
    String? fullName,
    String? organizationDepartment,
    String? employeeId,
    String? mobileNumber,
    String? emailId,
    String? dateOfBirth,
    String? gender,
    String? username,
    String? pin,
  }) {
    return ApplicantEnrolmentState(
      currentStep: currentStep ?? this.currentStep,
      pan: pan ?? this.pan,
      fullName: fullName ?? this.fullName,
      organizationDepartment:
          organizationDepartment ?? this.organizationDepartment,
      employeeId: employeeId ?? this.employeeId,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      emailId: emailId ?? this.emailId,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      username: username ?? this.username,
      pin: pin ?? this.pin,
    );
  }
}
