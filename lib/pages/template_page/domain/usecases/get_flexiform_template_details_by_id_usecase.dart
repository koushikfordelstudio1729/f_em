import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/repositories/template_repository.dart';

class GetFlexiformTemplateDetailsByIdUsecase {
  final TemplateRepository _templateRepository;

  GetFlexiformTemplateDetailsByIdUsecase(this._templateRepository);

  Future<List<FlexiFormTemplateDetailsEntity>> call(int templateId) async {
    return await _templateRepository
        .getFlexiformTemplateDetailsById(templateId);
  }
}
