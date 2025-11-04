import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_flexiform_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_form_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/base_template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_control_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';

abstract class TemplateRepository {
  Future<List<BaseTemplateEntity>> getTemplates(bool isLinkenvelope);
  Future<List<FlexiFormTemplateDetailsEntity>> getFlexiformTemplateDetailsById(
      int templateId);
  Future<FlexiFormControlDetailsEntity> fetchFlexiFormControls(
    int templateId,
    int pfDocumentId,
  );
  Future<InitiateEnvelopeResponseEntity> initiateTemplateFlexiform(
      InitiateFlexiformTemplateDto dto);
  Future<InitiateEnvelopeResponseEntity> initiateFormTemplateFlexiform(
      InitiateFormTemplateDto dto);
}
