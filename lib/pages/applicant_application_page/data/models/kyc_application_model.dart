import '../../../../commons/domain/entities/kyc_application_entity.dart';

class KycApplicationModel {
  final String applicationId;
  final String product;
  final String type;
  final String orgName;
  final String orgUnit;
  final double progressValue;
  final List<KycSectionModel> sections;

  KycApplicationModel({
    required this.applicationId,
    required this.product,
    required this.type,
    required this.orgName,
    required this.orgUnit,
    required this.progressValue,
    required this.sections,
  });

  factory KycApplicationModel.fromJson(Map<String, dynamic> json) {
    return KycApplicationModel(
      applicationId: json['applicationId'],
      product: json['product'],
      type: json['type'],
      orgName: json['orgName'],
      orgUnit: json['orgUnit'],
      progressValue: json['progressValue'],
      sections: List<KycSectionModel>.from(
          json['sections'].map((x) => KycSectionModel.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'applicationId': applicationId,
      'product': product,
      'type': type,
      'orgName': orgName,
      'orgUnit': orgUnit,
      'progressValue': progressValue,
      'sections': List<dynamic>.from(sections.map((x) => x.toJson())),
    };
  }

  KycApplicationEntity toEntity() {
    return KycApplicationEntity(
      applicationId: applicationId,
      product: product,
      type: type,
      orgName: orgName,
      orgUnit: orgUnit,
      progressValue: progressValue,
      sections: sections.map((e) => e.toEntity()).toList(),
    );
  }
}

class KycSectionModel {
  final String title;
  final int completed;
  final int total;
  final List<StepItemModel> steps;
  final bool showButton;
  final bool isExpanded;
  final bool isCancelled;

  KycSectionModel({
    required this.title,
    required this.completed,
    required this.total,
    required this.steps,
    this.showButton = false,
    this.isExpanded = false,
    this.isCancelled = false,
  });

  factory KycSectionModel.fromJson(Map<String, dynamic> json) {
    return KycSectionModel(
      title: json['title'],
      completed: json['completed'],
      total: json['total'],
      steps: List<StepItemModel>.from(
          json['steps'].map((x) => StepItemModel.fromJson(x))),
      showButton: json['showButton'] ?? false,
      isExpanded: json['isExpanded'] ?? false,
      isCancelled: json['isCancelled'] ?? false,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'completed': completed,
      'total': total,
      'steps': List<dynamic>.from(steps.map((x) => x.toJson())),
      'showButton': showButton,
      'isExpanded': isExpanded,
      'isCancelled': isCancelled,
    };
  }

  KycSectionEntity toEntity() {
    return KycSectionEntity(
      id: DateTime.now().toIso8601String(),
      title: title,
      completed: completed,
      total: total,
      steps: steps.map((e) => e.toEntity()).toList(),
      showButton: showButton,
      isExpanded: isExpanded,
      isCancelled: isCancelled,
    );
  }
}

class StepItemModel {
  final String title;
  final bool isCompleted;
  final String timestamp;
  final bool isAwaiting;

  StepItemModel({
    required this.title,
    required this.isCompleted,
    required this.timestamp,
    this.isAwaiting = false,
  });

  factory StepItemModel.fromJson(Map<String, dynamic> json) {
    return StepItemModel(
      title: json['title'],
      isCompleted: json['isCompleted'],
      timestamp: json['timestamp'],
      isAwaiting: json['isAwaiting'] ?? false,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'isCompleted': isCompleted,
      'timestamp': timestamp,
      'isAwaiting': isAwaiting,
    };
  }

  StepItemEntity toEntity() {
    return StepItemEntity(
      title: title,
      isCompleted: isCompleted,
      timestamp: timestamp,
      isAwaiting: isAwaiting,
    );
  }
}
