import 'package:em_signer_flutter/pages/template_page/domain/entities/base_template_entity.dart';

class TemplateFolderEntity extends BaseTemplateEntity {
  final List<BaseTemplateEntity> children;

  TemplateFolderEntity({
    required super.id,
    required super.name,
    required super.type,
    required this.children,
  }) : super(
          isFolder: true,
        );
}
