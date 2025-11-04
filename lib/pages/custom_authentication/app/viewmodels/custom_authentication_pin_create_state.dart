class CustomAuthenticationPinCreateState {
  final String setupPin;
  final String confirmPin;
  final bool obscurePin;
  final bool fingerprintEnabled;

  const CustomAuthenticationPinCreateState({
    this.setupPin = '',
    this.confirmPin = '',
    this.obscurePin = true,
    this.fingerprintEnabled = false,
  });

  CustomAuthenticationPinCreateState copyWith({
    String? setupPin,
    String? confirmPin,
    bool? obscurePin,
    bool? fingerprintEnabled,
  }) {
    return CustomAuthenticationPinCreateState(
      setupPin: setupPin ?? this.setupPin,
      confirmPin: confirmPin ?? this.confirmPin,
      obscurePin: obscurePin ?? this.obscurePin,
      fingerprintEnabled: fingerprintEnabled ?? this.fingerprintEnabled,
    );
  }
}
