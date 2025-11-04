class DocumentDetailsEntity {

  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final List<IndividulEntity> response;

  DocumentDetailsEntity({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response,
  });

}

class IndividulEntity{
  final String documentName;
  final String base64FileData;
  final int documentId;
  final bool isAttachment;

  IndividulEntity(
    {
      required this.documentName,
      required this.documentId,
      required this.base64FileData,
      required this.isAttachment,

    }
  );

}