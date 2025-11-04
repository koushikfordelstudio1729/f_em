import 'package:em_signer_flutter/commons/components/add_signature/domain/repositories/add_signature_repository.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/perform_esign_v3_dto.dart';

class PerformEsignV3Usecase {
  final AddSignatureRepository _addSignatureRepository;

  PerformEsignV3Usecase(this._addSignatureRepository);

  Future<bool> call(PerformEsignV3Dto dto) async {
    return await _addSignatureRepository.performEsignV3(dto);
  }
}
