import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../entities/certificate_details_entity.dart';

class GetCertificateUsecase {

  final OtherActionsRepository _repository;
  GetCertificateUsecase(this._repository);

  Future<CertificateDetailsEntity> call(int documentId){
    return _repository.getCertificateDetails(documentId);
  }

}