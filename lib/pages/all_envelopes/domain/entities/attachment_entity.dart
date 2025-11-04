class AttachmentEntity {
  final bool? isSuccess;
  final List<String>? messages;
  final int? errorCode;
  final List<IndividualAttachmentEntity>? response;

  AttachmentEntity({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response
  });

  factory AttachmentEntity.fromJson(Map<String, dynamic> json){
    return AttachmentEntity(
      isSuccess: json['IsSuccess'] ?? false,
       messages: json['Messages'] != null 
       ? List<String>.from(json['Messages']):[],  
       errorCode: json['ErrorCode'] ?? 0,
      response: (json['Response']!= null
      ?(json['Response'] as List)
      .map((v) => IndividualAttachmentEntity.fromJson(v)).toList(): []
      ),
      
    );
     
  }
  Map<String, dynamic> toJson() {
    return {
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': response?.map((v) => v.toJson()).toList(),
    };
  }
}

class IndividualAttachmentEntity{
  final int? documentId;
  final int? noOfPages;
  final String? attachmentName;
  final String? base64FileData;
  final double? fileSize;
  final int? uploadedBy;
  final String? uploadedDate;
  final String? description;
  final String? uploaderName;


  IndividualAttachmentEntity(
    {
      required this.documentId,
      required this.noOfPages,
      required this.attachmentName,
      required this.base64FileData,
      required this.fileSize,
      required this.uploadedBy,
      required this.uploadedDate,
      required this.description,
      required this.uploaderName,});

      Map<String, dynamic> toJson(){
        return{
        'DocumentId' : documentId,
        'NoOfPages'  : noOfPages,
        'AttachmentName': attachmentName,
        'Base64FileData': base64FileData,
        'FileSize': fileSize,
        'UploadedBy': uploadedBy,
        'UploadedDate': uploadedDate,
        'Description': description,
        'UploaderName': uploaderName
          };
      }

      factory IndividualAttachmentEntity.fromJson(Map<String, dynamic> json){
        return IndividualAttachmentEntity(
          documentId: json['DocumentId'], 
          noOfPages: json['NoOfPages'], 
          attachmentName: json['AttachmentName'], 
          base64FileData: json['Base64FileData'], 
          fileSize: json['FileSize'], 
          uploadedBy: json['UploadedBy'], 
          uploadedDate: json['UploadedDate'], 
          description: json['Description'], 
          uploaderName: json['UploaderName']);
      }
  
}