import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_flexiform_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/domain/repositories/template_repository.dart';

class InitiateFlexiformTemplateUsecase {
  final TemplateRepository _templateRepository;

  InitiateFlexiformTemplateUsecase(this._templateRepository);

  Future<InitiateEnvelopeResponseEntity> call(
      InitiateFlexiformTemplateDto dto) async {
    return await _templateRepository.initiateTemplateFlexiform(dto);
  }
}
