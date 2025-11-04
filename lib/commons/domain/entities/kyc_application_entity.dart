class KycApplicationEntity {
  final String applicationId;
  final String product;
  final String type;
  final String orgName;
  final String orgUnit;
  final double progressValue;
  final List<KycSectionEntity> sections;
  final bool isPasswordSet;

  KycApplicationEntity({
    required this.applicationId,
    required this.product,
    required this.type,
    required this.orgName,
    required this.orgUnit,
    required this.progressValue,
    required this.sections,
    this.isPasswordSet = false,
  });
}

class KycSectionEntity {
  final String id; 
  final String title;
  final int completed;
  final int total;
  final List<StepItemEntity> steps;
  final bool showButton;
  final bool isExpanded;
  final bool isCancelled;

  KycSectionEntity({
    required this.id,
    required this.title,
    required this.completed,
    required this.total,
    required this.steps,
    this.showButton = false,
    this.isExpanded = false,
    this.isCancelled = false,
  });
}

class StepItemEntity {
  final String title;
  final bool isCompleted;
  final String timestamp;
  final bool isAwaiting;

  StepItemEntity({
    required this.title,
    required this.isCompleted,
    required this.timestamp,
    this.isAwaiting = false,
  });
}
