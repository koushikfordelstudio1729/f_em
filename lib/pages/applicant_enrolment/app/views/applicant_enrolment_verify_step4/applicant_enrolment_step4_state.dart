class ApplicantEnrolmentStep4State {
  final String email;
  final String otp;
  final bool showOtp;
  final bool isOtpExpired;
  final int secondsRemaining;
  final bool isVerifying;

  ApplicantEnrolmentStep4State({
    required this.email,
    required this.otp,
    required this.showOtp,
    required this.isOtpExpired,
    required this.secondsRemaining,
    required this.isVerifying,
  });

  ApplicantEnrolmentStep4State copyWith({
    String? email,
    String? otp,
    bool? showOtp,
    bool? isOtpExpired,
    int? secondsRemaining,
    bool? isVerifying,
  }) {
    return ApplicantEnrolmentStep4State(
      email: email ?? this.email,
      otp: otp ?? this.otp,
      showOtp: showOtp ?? this.showOtp,
      isOtpExpired: isOtpExpired ?? this.isOtpExpired,
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      isVerifying: isVerifying ?? this.isVerifying,
    );
  }

  factory ApplicantEnrolmentStep4State.initial() {
    return ApplicantEnrolmentStep4State(
      email: '',
      otp: '',
      showOtp: false,
      isOtpExpired: false,
      secondsRemaining: 30,
      isVerifying: false,
    );
  }
}
