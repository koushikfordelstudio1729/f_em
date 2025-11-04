import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/domain/repositories/centralized_data_repository.dart';

class SetHsmCertificatePinUsecase {
  final CentralizedDataRepository repository;

  SetHsmCertificatePinUsecase(this.repository);

  Future<bool> call(HsmCertificateEntity hsmCertificate, String pin) async {
    return await repository.setHsmCertificatePin(hsmCertificate, pin);
  }
}
