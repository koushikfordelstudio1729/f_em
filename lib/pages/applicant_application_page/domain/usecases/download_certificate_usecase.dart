import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/certificate_entity.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/repositories/certificate_repository.dart';

class DownloadCertificateUseCase {
  final CertificateRepository _repository;

  DownloadCertificateUseCase({required CertificateRepository repository})
      : _repository = repository;

  Future<bool> call(String certificateId, String password) async {
    return await _repository.downloadCertificate(certificateId, password);
  }
}

class GetCertificateUseCase {
  final CertificateRepository _repository;

  GetCertificateUseCase({required CertificateRepository repository})
      : _repository = repository;

  Future<CertificateEntity?> call(String certificateId) async {
    return await _repository.getCertificate(certificateId);
  }
}

class ForgotPasswordUseCase {
  final CertificateRepository _repository;

  ForgotPasswordUseCase({required CertificateRepository repository})
      : _repository = repository;

  Future<bool> call(String email) async {
    return await _repository.sendPasswordReset(email);
  }
}
