class DocumentIdsEntity {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final List<ResponseEntity> response;

  const DocumentIdsEntity({
    this.isSuccess = false,
    this.messages = const [],
    this.errorCode = 0,
    this.response = const [],
  });

  factory DocumentIdsEntity.fromJson(Map<String, dynamic> json) {
    return DocumentIdsEntity(
      isSuccess: json['IsSuccess'] ?? false,
      messages: json['Messages'] != null 
        ? List<String>.from(json['Messages']) 
        : [],
      errorCode: json['ErrorCode'] ?? 0,
      response: json['Response'] != null
        ? (json['Response'] as List)
            .map((v) => ResponseEntity.fromJson(v))
            .toList()
        : [],
    );
  }

    Map<String, dynamic> toJson() {
      return {
        'IsSuccess': isSuccess,
        'Messages': messages,
        'ErrorCode': errorCode,
        'Response': response.map((v) => v.toJson()).toList(),
      };
    }
}

class ResponseEntity {
  final int documentId;
  final String documentName;
  final int subscriberId;

  const ResponseEntity({
    this.documentId = 0,
    this.documentName = '',
    this.subscriberId = 0,
  });

  factory ResponseEntity.fromJson(Map<String, dynamic> json) {
    return ResponseEntity(
      documentId: json['DocumentId'] ?? 0,
      documentName: json['DocumentName'] ?? '',
      subscriberId: json['SubscriberId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'DocumentId': documentId,
      'DocumentName': documentName,
      'SubscriberId': subscriberId,
    };
  }

 
}