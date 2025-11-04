class DeviceAuthenticationState {
  final String username;
  final String pin;
  final String mobile;
  final String applicationNumber;
  final String password;
  final String otp;
  final bool isUsernameValid;
  final bool isPinValid;
  final bool isMobileValid;
  final bool isApplicationNumberValid;
  final bool isPasswordValid;
  final bool isOtpValid;
  final bool isLoading;
  final int otpTimer;
  final bool canResendOtp;
  final String? errorMessage;

  const DeviceAuthenticationState({
    this.username = '',
    this.pin = '',
    this.mobile = '',
    this.applicationNumber = '',
    this.password = '',
    this.otp = '',
    this.isUsernameValid = false,
    this.isPinValid = false,
    this.isMobileValid = false,
    this.isApplicationNumberValid = false,
    this.isPasswordValid = false,
    this.isOtpValid = false,
    this.isLoading = false,
    this.otpTimer = 60,
    this.canResendOtp = false,
    this.errorMessage,
  });

  bool get canProceedFromDeviceAuth =>
      isUsernameValid && isPinValid && isMobileValid && !isLoading;

  bool get canProceedFromOtp => isOtpValid && !isLoading;

  bool get canDownloadCertificate =>
      isApplicationNumberValid && isPasswordValid && !isLoading;

  DeviceAuthenticationState copyWith({
    String? username,
    String? pin,
    String? mobile,
    String? applicationNumber,
    String? password,
    String? otp,
    bool? isUsernameValid,
    bool? isPinValid,
    bool? isMobileValid,
    bool? isApplicationNumberValid,
    bool? isPasswordValid,
    bool? isOtpValid,
    bool? isLoading,
    int? otpTimer,
    bool? canResendOtp,
    String? errorMessage,
  }) {
    return DeviceAuthenticationState(
      username: username ?? this.username,
      pin: pin ?? this.pin,
      mobile: mobile ?? this.mobile,
      applicationNumber: applicationNumber ?? this.applicationNumber,
      password: password ?? this.password,
      otp: otp ?? this.otp,
      isUsernameValid: isUsernameValid ?? this.isUsernameValid,
      isPinValid: isPinValid ?? this.isPinValid,
      isMobileValid: isMobileValid ?? this.isMobileValid,
      isApplicationNumberValid:
          isApplicationNumberValid ?? this.isApplicationNumberValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isOtpValid: isOtpValid ?? this.isOtpValid,
      isLoading: isLoading ?? this.isLoading,
      otpTimer: otpTimer ?? this.otpTimer,
      canResendOtp: canResendOtp ?? this.canResendOtp,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
