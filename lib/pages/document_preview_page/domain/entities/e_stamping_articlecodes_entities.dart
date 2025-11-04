class ArticleEntity {
  final String articleCode;
  final String articleName;

  const ArticleEntity({required this.articleCode, required this.articleName});

  // Factory method to create an instance from JSON
  factory ArticleEntity.fromJson(Map<String, dynamic> json) {
    return ArticleEntity(
      articleCode: json['ArticalCode'] ?? '',
      articleName: json['ArticalName'] ?? '',
    );
  }

  // Method to convert instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'ArticalCode': articleCode,
      'ArticalName': articleName,
    };
  }
}
