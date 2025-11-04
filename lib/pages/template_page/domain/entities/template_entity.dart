import 'package:em_signer_flutter/pages/template_page/domain/entities/base_template_entity.dart';

class TemplateEntity extends BaseTemplateEntity {
  TemplateEntity({
    required super.id,
    required super.name,
    required super.type,
  }) : super(
          isFolder: false,
        );
}
