class AuthorizedSignatoryEnrolmentStep3State {
  final bool isLoading;
  final String? mobileNumber;
  final String? emailAddress;
  final bool isFormValid;

  const AuthorizedSignatoryEnrolmentStep3State({
    this.isLoading = false,
    this.mobileNumber,
    this.emailAddress,
    this.isFormValid = false,
  });

  factory AuthorizedSignatoryEnrolmentStep3State.initial() {
    return const AuthorizedSignatoryEnrolmentStep3State(
      isLoading: false,
      mobileNumber: null,
      emailAddress: null,
      isFormValid: false,
    );
  }

  AuthorizedSignatoryEnrolmentStep3State copyWith({
    bool? isLoading,
    String? mobileNumber,
    String? emailAddress,
    bool? isFormValid,
  }) {
    return AuthorizedSignatoryEnrolmentStep3State(
      isLoading: isLoading ?? this.isLoading,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      emailAddress: emailAddress ?? this.emailAddress,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }
}
