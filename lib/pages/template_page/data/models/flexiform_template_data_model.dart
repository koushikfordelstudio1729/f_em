import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';
class FlexiformTemplateDataModel {
  final String documentName;
  final int documentId;
  final String? base64FileData;
  final int? pageSize;

  FlexiformTemplateDataModel({
    required this.documentName,
    required this.documentId,
    this.base64FileData,
    this.pageSize,
  });

  factory FlexiformTemplateDataModel.fromJson(Map<String, dynamic> json) {
    return FlexiformTemplateDataModel(
      documentName: json['DocumentName'] as String? ?? '',
      documentId: (json['DocumentID'] as num?)?.toInt() ??
          0, // Note: API sends DocumentID, not DocumentId
      base64FileData: json['Base64FileData'] as String?,
      pageSize: (json['PageSize'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'DocumentName': documentName, // Match API case
      'DocumentID': documentId, // Match API case
      'Base64FileData': base64FileData,
      'PageSize': pageSize,
    };
  }

  FlexiFormTemplateDetailsEntity toEntity() {
    return FlexiFormTemplateDetailsEntity(
      documentName: documentName,
      documentId: documentId,
      base64FileData: base64FileData,
      pageSize: pageSize,
    );
  }
}
