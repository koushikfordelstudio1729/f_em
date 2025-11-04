class SetupCredentialsState {
  final String setupUsername;
  final String setupPin;
  final String confirmPin;
  final bool isLoading;
  final bool isSubmitting;

  // Sample data fields from backend or external source
  final String productName;
  final String applicationId;
  final String applicantName;
  final String mobile;
  final String emailId;
  final String pan;
  final String dob;

  const SetupCredentialsState({
    this.setupUsername = '',
    this.setupPin = '',
    this.confirmPin = '',
    this.isLoading = false,
      this.isSubmitting = false,
    this.productName = '',
    this.applicationId = '',
    this.applicantName = '',
    this.mobile = '',
    this.emailId = '',
    this.pan = '',
    this.dob = '',
  });

  SetupCredentialsState copyWith({
    String? setupUsername,
    String? setupPin,
    String? confirmPin,
    bool? isLoading,
    bool? isSubmitting,
    String? productName,
    String? applicationId,
    String? applicantName,
    String? mobile,
    String? emailId,
    String? pan,
    String? dob,
  }) {
    return SetupCredentialsState(
      setupUsername: setupUsername ?? this.setupUsername,
      setupPin: setupPin ?? this.setupPin,
      confirmPin: confirmPin ?? this.confirmPin,
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      productName: productName ?? this.productName,
      applicationId: applicationId ?? this.applicationId,
      applicantName: applicantName ?? this.applicantName,
      mobile: mobile ?? this.mobile,
      emailId: emailId ?? this.emailId,
      pan: pan ?? this.pan,
      dob: dob ?? this.dob,
    );
  }
}
