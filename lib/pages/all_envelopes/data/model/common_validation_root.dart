import '../../domain/entities/validation_report_response_entity.dart';

class CommonValidationRoot {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final String? response;

  CommonValidationRoot(
      {required this.isSuccess,
      required this.messages,
      required this.errorCode,
      required this.response});

  Map<String, dynamic> toJson() {
    return {
      'IsSuccess': isSuccess,
      ' Messages': messages,
      'ErrorCode': errorCode,
      'Response': response
    };
  }

  factory CommonValidationRoot.fromJson(Map<String, dynamic> json) {
    return CommonValidationRoot(
        isSuccess: json['IsSuccess'],
        messages: (json['Messages'] as List?)!.map((dynamic e) => e as String).toList(),
        errorCode: json['ErrorCode'],
        response: json['Response'] != null ? json['Response']: '');
  }

  ValidationReportResponseEntity toEntity() {
    return ValidationReportResponseEntity(
        isSuccess: isSuccess, 
        messages: messages, 
        response: response!
        );
  }
}
