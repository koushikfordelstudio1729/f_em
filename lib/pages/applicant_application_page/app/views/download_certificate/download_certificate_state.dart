import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/certificate_entity.dart';

class DownloadCertificateState {
  final String password;
  final bool obscurePassword;
  final bool isLoading;
  final bool isDownloading;
  final bool isSuccess;
  final String? error;
  final CertificateEntity? certificate;
  final bool isPasswordValid;
  final String email;

  DownloadCertificateState({
    this.password = '',
    this.obscurePassword = true,
    this.isLoading = false,
    this.isDownloading = false,
    this.isSuccess = false,
    this.error,
    this.certificate,
    this.isPasswordValid = false,
    this.email = '',
  });

  bool get canDownload {
    return password.isNotEmpty &&
        password.length >= 6 &&
        !isLoading &&
        !isDownloading;
  }

  DownloadCertificateState copyWith({
    String? password,
    bool? obscurePassword,
    bool? isLoading,
    bool? isDownloading,
    bool? isSuccess,
    String? error,
    CertificateEntity? certificate,
    bool? isPasswordValid,
    String? email,
  }) {
    return DownloadCertificateState(
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      isLoading: isLoading ?? this.isLoading,
      isDownloading: isDownloading ?? this.isDownloading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error,
      certificate: certificate ?? this.certificate,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      email: email ?? this.email,
    );
  }
}
