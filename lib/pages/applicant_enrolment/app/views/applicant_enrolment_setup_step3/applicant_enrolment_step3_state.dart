// applicant_enrolment_step3_state.dart

class ApplicantEnrolmentStep3State {
  // Step 3: Setup Credentials
  final String username;
  final String pin;
  final String confirmPin;

  // UI States
  final bool obscurePin;
  final bool obscureConfirmPin;

  // Validation states
  final bool isStep3Valid;
  final String? pinErrorMessage;

  const ApplicantEnrolmentStep3State({
    this.username = '',
    this.pin = '',
    this.confirmPin = '',
    this.obscurePin = true,
    this.obscureConfirmPin = true,
    this.isStep3Valid = false,
    this.pinErrorMessage,
  });

  ApplicantEnrolmentStep3State copyWith({
    String? username,
    String? pin,
    String? confirmPin,
    bool? obscurePin,
    bool? obscureConfirmPin,
    bool? isStep3Valid,
    String? pinErrorMessage,
  }) {
    final newState = ApplicantEnrolmentStep3State(
      username: username ?? this.username,
      pin: pin ?? this.pin,
      confirmPin: confirmPin ?? this.confirmPin,
      obscurePin: obscurePin ?? this.obscurePin,
      obscureConfirmPin: obscureConfirmPin ?? this.obscureConfirmPin,
      isStep3Valid: isStep3Valid ?? this.isStep3Valid,
      pinErrorMessage: pinErrorMessage ?? this.pinErrorMessage,
    );

    // Auto-calculate validation if not explicitly provided
    if (isStep3Valid == null) {
      return newState.copyWith(isStep3Valid: newState.isCredentialsValid);
    }

    return newState;
  }

  factory ApplicantEnrolmentStep3State.initial() {
    return const ApplicantEnrolmentStep3State();
  }

  // Validation helpers
  bool get isPinValid =>
      pin.length == 4 && confirmPin.length == 4 && pin == confirmPin;

  bool get isCredentialsValid => username.trim().isNotEmpty && isPinValid;

  String? get pinMismatchError {
    if (pin.length == 4 && confirmPin.length == 4 && pin != confirmPin) {
      return 'PIN does not match';
    }
    return null;
  }

  // Get form data for submission
  Map<String, dynamic> getFormData() {
    return {
      'username': username,
      'pin': pin,
    };
  }
}
