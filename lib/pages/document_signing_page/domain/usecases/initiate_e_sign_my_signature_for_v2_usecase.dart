import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/flexi_esign_response_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_sign_dto.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class InitiateESignMySignatureForV2Usecase {
  final DocumentSigningRepository _repository;

  InitiateESignMySignatureForV2Usecase(this._repository);

  Future<FlexiEsignResponseEntity> call(ESignDto dto) async {
    return await _repository.initiateEsignMySignatureForV2(dto);
  }
}
