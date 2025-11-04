class MobileVerficationState {
  final String mobileNumber;
  final bool isMobileField;
  final String otp;
  final int timerSeconds;
  final bool isTimerRunning;

  const MobileVerficationState({
    this.mobileNumber = '',
    this.isMobileField = true,
    this.otp = '',
    this.timerSeconds = 0,
    this.isTimerRunning = false,
  });

  MobileVerficationState copyWith({
    String? mobileNumber,
    bool? isMobileField,
    String? otp,
    int? timerSeconds,
    bool? isTimerRunning,
  }) {
    return MobileVerficationState(
      mobileNumber: mobileNumber ?? this.mobileNumber,
      isMobileField: isMobileField ?? this.isMobileField,
      otp: otp ?? this.otp,
      timerSeconds: timerSeconds ?? this.timerSeconds,
      isTimerRunning: isTimerRunning ?? this.isTimerRunning,
    );
  }

  @override
  String toString() {
    return 'MobileVerficationState(mobileNumber: $mobileNumber, isMobileField: $isMobileField)';
  }
}
