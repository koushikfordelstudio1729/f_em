enum EnableTOtpStatus {
  initial,
  loading,
  success,
  error,
}

class EnableTOtpState {
  final EnableTOtpStatus status;
  final String totpCode;
  final String uniqueCode;
  final String? errorMessage;

  const EnableTOtpState({
    this.status = EnableTOtpStatus.initial,
    this.totpCode = '',
    this.uniqueCode = '5643', // Default unique code
    this.errorMessage,
  });

  EnableTOtpState copyWith({
    EnableTOtpStatus? status,
    String? totpCode,
    String? uniqueCode,
    String? errorMessage,
  }) {
    return EnableTOtpState(
      status: status ?? this.status,
      totpCode: totpCode ?? this.totpCode,
      uniqueCode: uniqueCode ?? this.uniqueCode,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
