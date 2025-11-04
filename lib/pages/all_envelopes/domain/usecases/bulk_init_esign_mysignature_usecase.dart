import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/bulk_init_esign_repository.dart';

import '../entities/bulk_eign_my_signature_entity.dart';

class BulkInitEsignMysignatureUsecase {

  BulkInitEsignRepository _repository;
  BulkInitEsignMysignatureUsecase(this._repository);

  Future<BulkeSignMySignatureResponseEntity> call(List<Map<String, dynamic>> workflowDetails){
    final response = _repository.bulkInitiateeSignMySignature(workflowDetails);
    return response;
  }

}