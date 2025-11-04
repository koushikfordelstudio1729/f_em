import 'package:em_signer_flutter/commons/components/add_signature/data/models/get_esign_status_response_model.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/repositories/add_signature_repository.dart';

class GetSignStatusForV2Usecase {
  final AddSignatureRepository _addSignatureRepository;

  GetSignStatusForV2Usecase(this._addSignatureRepository);

  Future<GetEsignStatusResponseModel> call(String transactionNumber) async {
    return await _addSignatureRepository.getSignStatusForV2(transactionNumber);
  }
}
