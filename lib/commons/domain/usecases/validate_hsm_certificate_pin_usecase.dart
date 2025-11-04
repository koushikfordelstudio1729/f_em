import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/domain/repositories/centralized_data_repository.dart';

class ValidateHsmCertificatePinUsecase {
  final CentralizedDataRepository repository;

  ValidateHsmCertificatePinUsecase(this.repository);

  Future<bool> call(HsmCertificateEntity hsmCertificate, String pin) async {
    return await repository.validteHsmCertificatePin(hsmCertificate, pin);
  }
}
