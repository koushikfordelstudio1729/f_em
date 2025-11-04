class EstampingStateEntity {
  final String stateName;
  final String stateCode;

  const EstampingStateEntity(
      {required this.stateName, required this.stateCode});

  // Factory method to create an instance from JSON
  factory EstampingStateEntity.fromJson(Map<String, dynamic> json) {
    return EstampingStateEntity(
      stateName: json['StateName'] ?? '',
      stateCode: json['StateCode'] ?? '',
    );
  }

  // Method to convert instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'StateName': stateName,
      'StateCode': stateCode,
    };
  }

  @override
  String toString() {
    return 'EstampingStateEntity{stateName: $stateName, stateCode: $stateCode}';
  }
}
