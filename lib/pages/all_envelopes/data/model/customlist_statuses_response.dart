import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/custom_list_statuses_entity.dart';

class CustomlistStatusesResponse {
  final bool? isSuccess;
  final List<String>? messages;
  final List<CustomStatusResponse>? response;
  final int? errorCode;

  CustomlistStatusesResponse({required this.isSuccess, required this.messages, required this.errorCode, required this.response});

  factory CustomlistStatusesResponse.fromJson(Map<String, dynamic> json){
      return CustomlistStatusesResponse(
      isSuccess: json['IsSuccess'] ?? false,
      messages: json['Messages'],
      errorCode: json['ErrorCode'] ?? 0,
      response: (json['Response'] as List?)
              ?.map((item) => CustomStatusResponse.fromJson(item))
              .toList() ??
          [],
    );
    }
     Map<String, dynamic> toJson() {
    return {
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': response!.map((item) => item.toJson()).toList(),
    };
  }
  CustomListStatusesEntity toEntity(){
    return CustomListStatusesEntity(
        isSuccess: isSuccess!,
        messages: messages,
        errorCode: errorCode,
        responses: response!.map((item) => item.toEntity()).toList(),
    );
  }
      
  }

  
class CustomStatusResponse{
  final String? description;
  final int? statusId;
  CustomStatusResponse({required this.description, required this.statusId});

  factory CustomStatusResponse.fromJson(Map<String, dynamic> json){
    return CustomStatusResponse(description: json['Description'] ?? '', statusId: json['StatusID'] ?? 0);
  }

  Map<String, dynamic> toJson(){

    return{
      'Description': description,
      'StatusID': statusId,
    };
  }
  CustomEntity toEntity(){
    return CustomEntity(statusID: statusId, description: description);
  }
  
}