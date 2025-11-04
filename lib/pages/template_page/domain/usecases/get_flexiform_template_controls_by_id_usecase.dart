import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_control_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/repositories/template_repository.dart';

class GetFlexiformTemplateControlsByIdUsecase {
  final TemplateRepository _templateRepository;

  GetFlexiformTemplateControlsByIdUsecase(this._templateRepository);

  Future<FlexiFormControlDetailsEntity> call(
    int templateId,
    int pfDocumentId,
  ) async {
    return await _templateRepository.fetchFlexiFormControls(
      templateId,
      pfDocumentId,
    );
  }
}
