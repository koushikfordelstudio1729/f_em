import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/domain/repositories/centralized_data_repository.dart';

class GetHsmCertificateListUsecase {
  final CentralizedDataRepository repository;

  GetHsmCertificateListUsecase(this.repository);

  Future<List<HsmCertificateEntity>> call() async {
    return await repository.getHsmCertificates();
  }
}
