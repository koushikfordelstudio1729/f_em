class OrganizationApplicantStepOneState {
  final String mobileNumber;
  final bool isMobileField;
  final bool isOtpValid;
  final String otp;
  final String otpError;
  final bool isLoading;
  final int timerSeconds;
  final bool isTimerRunning;

  const OrganizationApplicantStepOneState({
    this.mobileNumber = '',
    this.otp = '',
    this.otpError = '',
    this.isMobileField = true,
    this.isOtpValid = false,
    this.isLoading = false,
    this.timerSeconds = 0,
    this.isTimerRunning = false,
  });

  OrganizationApplicantStepOneState copyWith({
    String? mobileNumber,
    bool? isMobileField,
    bool? isOtpValid,
    String? otp,
    String? otpError,
    bool? isLoading,
    int? timerSeconds,
    bool? isTimerRunning,
  }) {
    return OrganizationApplicantStepOneState(
      mobileNumber: mobileNumber ?? this.mobileNumber,
      isMobileField: isMobileField ?? this.isMobileField,
      isOtpValid: isOtpValid ?? this.isOtpValid,
      otp: otp ?? this.otp,
      otpError: otpError ?? this.otpError,
      isLoading: isLoading ?? this.isLoading,
      timerSeconds: timerSeconds ?? this.timerSeconds,
      isTimerRunning: isTimerRunning ?? this.isTimerRunning,
    );
  }
}
