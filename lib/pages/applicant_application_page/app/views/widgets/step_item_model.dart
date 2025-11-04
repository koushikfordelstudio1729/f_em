
class StepItemModel {
  final String title;
  final bool isCompleted;
  final String timestamp;
  final bool isAwaiting;

  const StepItemModel({
    required this.title,
    required this.isCompleted,
    required this.timestamp,
    this.isAwaiting = false,
  });
}
