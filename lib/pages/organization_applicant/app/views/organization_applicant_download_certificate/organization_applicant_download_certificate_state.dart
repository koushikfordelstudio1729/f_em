class OrganizationApplicantDownloadCertificateState {
  final bool isNoticeShown;
  final String applicaitonNumber;
  final String password;
  final bool isLoading;

  const OrganizationApplicantDownloadCertificateState({
    this.isNoticeShown = true,
    this.applicaitonNumber = '',
    this.password = '',
    this.isLoading = false,
  });

  OrganizationApplicantDownloadCertificateState copyWith({
    bool? isNoticeShown,
    String? applicaitonNumber,
    String? password,
    bool? isLoading,
  }) {
    return OrganizationApplicantDownloadCertificateState(
      isNoticeShown: isNoticeShown ?? this.isNoticeShown,
      applicaitonNumber: applicaitonNumber ?? this.applicaitonNumber,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}