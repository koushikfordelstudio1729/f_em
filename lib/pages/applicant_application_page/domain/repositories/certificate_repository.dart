import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/certificate_entity.dart';

abstract class CertificateRepository {
  Future<CertificateEntity?> getCertificate(String certificateId);
  Future<bool> downloadCertificate(String certificateId, String password);
  Future<bool> sendPasswordReset(String email);
}
