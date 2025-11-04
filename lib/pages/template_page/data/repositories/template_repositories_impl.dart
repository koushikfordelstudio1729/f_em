import 'package:em_signer_flutter/commons/utils/template_organizer.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/template_page/data/datasources/template_datasource.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_flexiform_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_form_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/template_model.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/base_template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_control_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/repositories/template_repository.dart';

class TemplateRepositoryImpl extends TemplateRepository {
  final TemplateDatasource datasource;

  TemplateRepositoryImpl(this.datasource);

  @override
  Future<List<BaseTemplateEntity>> getTemplates(bool isLinkenvelope) async {
    List<TemplateModel> templates =
        await datasource.getTemplates(isLinkenvelope);
    final organizedTemplates = TemplateOrganizer.organizeTemplates(templates);
    return organizedTemplates;
  }

  @override
  Future<List<FlexiFormTemplateDetailsEntity>> getFlexiformTemplateDetailsById(
      int templateId) async {
    return (await datasource.getFlexiformTemplateDetailsById(templateId))
        .map((e) => e.toEntity())
        .toList();
  }

  @override
  Future<FlexiFormControlDetailsEntity> fetchFlexiFormControls(
      int templateId, int pfDocumentId) async {
    return (await datasource.getFlexiFormControlDetailsById(
            templateId, pfDocumentId))
        .toEntity();
  }

  @override
  Future<InitiateEnvelopeResponseEntity> initiateTemplateFlexiform(
      InitiateFlexiformTemplateDto dto) async {
    return (await datasource.initiatePFWorkflow(dto)).toEntity();
  }

  @override
  Future<InitiateEnvelopeResponseEntity> initiateFormTemplateFlexiform(
      InitiateFormTemplateDto dto) async {
    return (await datasource.initiateWorkflow(dto)).toEntity();
  }
}
