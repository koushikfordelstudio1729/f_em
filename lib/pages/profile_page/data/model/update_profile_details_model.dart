class UpdateProfileDetailsModel {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final bool response;

  UpdateProfileDetailsModel({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response,
  });

  // A factory constructor to create an instance from JSON
  factory UpdateProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return UpdateProfileDetailsModel(
      isSuccess: json['IsSuccess'] as bool,
      messages: List<String>.from(json['Messages']),
      errorCode: json['ErrorCode'] as int,
      response: json['Response'] as bool,
    );
  }

  // A method to convert the model to JSON
  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'messages': messages,
      'errorCode': errorCode,
      'response': response,
    };
  }
}