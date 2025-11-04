import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_form_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/domain/repositories/template_repository.dart';

class InitiateFormTemplateUsecase {
  final TemplateRepository _templateRepository;

  InitiateFormTemplateUsecase(this._templateRepository);

  Future<InitiateEnvelopeResponseEntity> call(
      InitiateFormTemplateDto dto) async {
    return await _templateRepository.initiateFormTemplateFlexiform(dto);
  }
}
