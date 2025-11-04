import 'package:em_signer_flutter/pages/template_page/data/models/template_model.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/base_template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_folder_entity.dart';

class TemplateOrganizer {
  // Transforms flat template list into hierarchical structure
  static List<BaseTemplateEntity> organizeTemplates(
      List<TemplateModel> templates) {
    // Check if a template is a folder by looking for children
    bool isTemplateFolder(int templateId) {
      return templates.any((t) => t.parentId == templateId);
    }

    // Recursively get children for a parent template
    List<BaseTemplateEntity> getChildTemplates(int parentId) {
      final children = templates.where((t) => t.parentId == parentId).toList();

      return children.map((child) {
        if (isTemplateFolder(child.templateId)) {
          return TemplateFolderEntity(
            id: child.templateId,
            name: child.templateName,
            type: child.templateType,
            children: getChildTemplates(child.templateId),
          );
        } else {
          return TemplateEntity(
            id: child.templateId,
            name: child.templateName,
            type: child.templateType,
          );
        }
      }).toList();
    }

    // Start with root templates (parentId = 0)
    return getChildTemplates(0);
  }
}
