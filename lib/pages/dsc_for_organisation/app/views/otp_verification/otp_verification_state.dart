class OtpVerificationState {
  final bool isLoading;
  final String username;
  final String pin;
  final String confirmPin;
  final bool showPin;
  final String? usernameError;
  final String? pinError;
  final String? confirmPinError;
  final bool hasPinMismatch;
  final bool isFormValid;

  OtpVerificationState({
    required this.isLoading,
    required this.username,
    required this.pin,
    required this.confirmPin,
    this.showPin = false,
    this.usernameError,
    this.pinError,
    this.confirmPinError,
    this.hasPinMismatch = false,
    this.isFormValid = false,
  });

  factory OtpVerificationState.initial() {
    return OtpVerificationState(
      isLoading: false,
      username: '',
      pin: '',
      confirmPin: '',
      showPin: false,
      hasPinMismatch: false,
      isFormValid: false,
    );
  }

  OtpVerificationState copyWith({
    bool? isLoading,
    String? username,
    String? pin,
    String? confirmPin,
    bool? showPin,
    String? usernameError,
    String? pinError,
    String? confirmPinError,
    bool? hasPinMismatch,
    bool? isFormValid,
  }) {
    return OtpVerificationState(
      isLoading: isLoading ?? this.isLoading,
      username: username ?? this.username,
      pin: pin ?? this.pin,
      confirmPin: confirmPin ?? this.confirmPin,
      showPin: showPin ?? this.showPin,
      usernameError: usernameError,
      pinError: pinError,
      confirmPinError: confirmPinError,
      hasPinMismatch: hasPinMismatch ?? this.hasPinMismatch,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }
}
