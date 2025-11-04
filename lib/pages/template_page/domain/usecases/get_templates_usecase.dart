import 'package:em_signer_flutter/pages/template_page/domain/entities/base_template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/repositories/template_repository.dart';

class GetTemplatesUseCase {
  final TemplateRepository _templateRepository;

  GetTemplatesUseCase(this._templateRepository);

  Future<List<BaseTemplateEntity>> call(bool isLinkenvelope)async {
    return _templateRepository.getTemplates(isLinkenvelope);
  }
}
