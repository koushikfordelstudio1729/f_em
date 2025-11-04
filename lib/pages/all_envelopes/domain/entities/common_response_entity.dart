class CommonResponseEntity {

  final bool isSuccess;
  final List<dynamic> messages;
  final dynamic response;

  CommonResponseEntity({required this.isSuccess, required this.messages, this.response});
  CommonResponseEntity copyWith({
    required bool isSuccess,
    required List<dynamic> messages,
    required dynamic response,
}){
  return CommonResponseEntity(isSuccess: isSuccess, messages: messages, response: response);
}
  
}