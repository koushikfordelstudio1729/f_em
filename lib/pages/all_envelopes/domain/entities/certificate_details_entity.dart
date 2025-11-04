class CertificateDetailsEntity {
  final bool? isSuccess;
  final List<String>? messages;
  final int? errorCode;
  final String? response;

  CertificateDetailsEntity(
      {required this.isSuccess,
      required this.messages,
      required this.errorCode,
      required this.response});


      CertificateDetailsEntity copyWith({
        required bool isSuccess,
        required List<String> messages,
        required int errorCode,
        required String response
      }){
        return CertificateDetailsEntity(
          isSuccess: isSuccess, 
          messages: messages, 
          errorCode: errorCode, 
          response: response
          );
      }
}
