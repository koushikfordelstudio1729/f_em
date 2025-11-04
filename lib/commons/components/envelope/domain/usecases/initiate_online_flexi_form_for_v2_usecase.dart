import 'package:em_signer_flutter/commons/components/envelope/data/models/initiate_envelope_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';

class InitiateOnlineFlexiFormForV2Usecase {
  final GlobalEnvelopeRepository _globalEnvelopeRepository;

  InitiateOnlineFlexiFormForV2Usecase(this._globalEnvelopeRepository);

  Future<InitiateEnvelopeResponseEntity> call(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos) async {
    return await _globalEnvelopeRepository
        .initiateOnlineFlexiformForV2(initiateEnvelopeDtos);
  }
}
