class AadhaarOtpVerificationState {
  final String otp;
  final bool isChecked;
  final int timerSeconds;
  final bool isTimerRunning;
  final bool isAuthenticating;
  final bool canAuthenticate;
  final bool showFullText;
  final String otpError;

  const AadhaarOtpVerificationState({
    this.otp = "",
    this.isChecked = false,
    this.timerSeconds = 30,
    this.isTimerRunning = false,
    this.isAuthenticating = false,
    this.canAuthenticate = false,
    this.showFullText = false,
    this.otpError = "",
  });

  AadhaarOtpVerificationState copyWith({
    String? otp,
    bool? isChecked,
    int? timerSeconds,
    bool? isTimerRunning,
    bool? isAuthenticating,
    bool? canAuthenticate,
    bool? showFullText,
    String? otpError,
  }) {
    return AadhaarOtpVerificationState(
      otp: otp ?? this.otp,
      isChecked: isChecked ?? this.isChecked,
      timerSeconds: timerSeconds ?? this.timerSeconds,
      isTimerRunning: isTimerRunning ?? this.isTimerRunning,
      isAuthenticating: isAuthenticating ?? this.isAuthenticating,
      canAuthenticate: canAuthenticate ?? this.canAuthenticate,
      showFullText: showFullText ?? this.showFullText,
      otpError: otpError ?? this.otpError,
    );
  }
}
