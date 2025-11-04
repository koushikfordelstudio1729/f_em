class TemplateModel {
  final int templateId;
  final String templateName;
  final int parentId;
  final int templateType;
  final int subscriberId;

  TemplateModel({
    required this.templateId,
    required this.templateName,
    required this.parentId,
    required this.templateType,
    required this.subscriberId,
  });

  factory TemplateModel.fromJson(Map<String, dynamic> json) {
    return TemplateModel(
      templateId: json['TemplateId'] as int,
      templateName: json['TemplateName'] as String,
      parentId: json['ParentId'] as int,
      templateType: json['TemplateType'] as int,
      subscriberId: json['SubscriberId'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'TemplateId': templateId,
      'TemplateName': templateName,
      'ParentId': parentId,
      'TemplateType': templateType,
      'SubscriberId': subscriberId,
    };
  }
}
