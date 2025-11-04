class ValidationReportResponseEntity {

  final bool isSuccess;
  final List<String> messages;
  final String? response;
  ValidationReportResponseEntity({required this.isSuccess, required this.messages, required this.response});

  ValidationReportResponseEntity copyWith({
        required final bool isSuccess,
        required final List<String> messages,
        required final String? response,
  }){
      return ValidationReportResponseEntity(
        isSuccess: isSuccess, 
        messages: messages, 
        response: response
      );
  }

}