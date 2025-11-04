class OrganizationApplicantStepTwoState {
  final String pin;
  final bool obscurePin;
  final String pinError;
  final bool isSubmiting;

  const OrganizationApplicantStepTwoState({
    this.pin = '',
    this.obscurePin = false,
    this.pinError = '',
    this.isSubmiting = false,
  });

  OrganizationApplicantStepTwoState copyWith({
    String? pin,
    bool? obscurePin,
    String? pinError,
    bool? isSubmiting,
  }) {
    return OrganizationApplicantStepTwoState(
      pin: pin ?? this.pin,
      obscurePin: obscurePin ?? this.obscurePin,
      pinError: pinError ?? this.pinError,
      isSubmiting: isSubmiting ?? this.isSubmiting,
    );
  }
}
