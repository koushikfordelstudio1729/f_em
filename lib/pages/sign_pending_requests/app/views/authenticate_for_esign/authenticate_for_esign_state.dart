class AuthenticateForEsignState {
  final bool isLoading;
  final String aspName;
  final String kycId;
  final String username;
  final String transactionId;
  final bool isUsingDeviceCertificate;
  final String kycPin;
  final bool isKycPinHidden;
  final String kycPinError;
  final String certificatePassword;
  final bool isCertificatePasswordHidden;
  final String certificatePasswordError;
  final String selectedCertificate;
  final bool isAgreed;
  final bool isReadMoreActive;
  final String? error;

  final List<String> signedDocuments;
  final bool isSingingCompleted;
  final String certificateId;

  const AuthenticateForEsignState({
    this.isLoading = false,
    this.error,
    this.aspName = '',
    this.kycId = '',  
    this.username = '',
    this.transactionId = '',
    this.isUsingDeviceCertificate = false,
    this.kycPin = '',
    this.isKycPinHidden = false,
    this.kycPinError = '',
    this.certificatePassword = '',
    this.isCertificatePasswordHidden = false,
    this.certificatePasswordError = '',
    this.selectedCertificate = '',
    this.isAgreed = false,
    this.isReadMoreActive = false,

    this.signedDocuments = const [],
    this.isSingingCompleted = false,
    this.certificateId = '',
  });

  AuthenticateForEsignState copyWith({
    bool? isLoading,
    String? error,
    String? aspName,
    String? kycId,
    String? username,
    String? transactionId,
    bool? isUsingDeviceCertificate,
    String? kycPin,
    String? kycPinError,
    bool? isKycPinHidden,
    String? certificatePassword,
    bool? isCertificatePasswordHidden,
    String? certificatePasswordError,
    String? selectedCertificate,
    bool? isAgreed,
    bool? isReadMoreActive,

    List<String>? signedDocuments,
    bool? isSingingCompleted,
    String? certificateId,
    
  }) {
    return AuthenticateForEsignState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      aspName: aspName ?? this.aspName,
      kycId: kycId ?? this.kycId,
      username: username ?? this.username,
      transactionId: transactionId ?? this.transactionId,
      isUsingDeviceCertificate: isUsingDeviceCertificate ?? this.isUsingDeviceCertificate,
      kycPin: kycPin ?? this.kycPin,
      kycPinError: kycPinError ?? this.kycPinError,
      isKycPinHidden: isKycPinHidden ?? this.isKycPinHidden,
      certificatePassword: certificatePassword ?? this.certificatePassword,
      isCertificatePasswordHidden: isCertificatePasswordHidden ?? this.isCertificatePasswordHidden,
      certificatePasswordError: certificatePasswordError ?? this.certificatePasswordError,
      selectedCertificate: selectedCertificate ?? this.selectedCertificate,
      isAgreed: isAgreed ?? this.isAgreed,
      isReadMoreActive: isReadMoreActive ?? this.isReadMoreActive,

      signedDocuments: signedDocuments ?? this.signedDocuments,
      isSingingCompleted: isSingingCompleted ?? this.isSingingCompleted,
      certificateId: certificateId ?? this.certificateId,
    );
  }
}