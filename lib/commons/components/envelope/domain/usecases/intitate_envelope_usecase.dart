import 'package:em_signer_flutter/commons/components/envelope/data/models/initiate_envelope_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';

class IntitateEnvelopeUsecase {
  final GlobalEnvelopeRepository _envelopeRepository;

  IntitateEnvelopeUsecase(this._envelopeRepository);

  Future<InitiateEnvelopeResponseEntity> call(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos) async {
    return await _envelopeRepository
        .initiateOnlineFlexiform(initiateEnvelopeDtos, isDraft: false);
  }
}
