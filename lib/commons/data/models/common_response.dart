import '../../../pages/all_envelopes/domain/entities/common_response_entity.dart';

class CommonResponse {
  final bool IsSuccess;
  final List<dynamic> messages;
  final dynamic Response;

  CommonResponse({required this.IsSuccess, required this.messages, this.Response});

  Map<String, dynamic> toJson(){
    return{
      'IsSuccess': IsSuccess,
      'Messages': messages,
      'Response': Response,
    };
  }

  factory CommonResponse.fromJson(Map<String, dynamic> json){
    return CommonResponse(IsSuccess: json ['IsSuccess'],
         messages: json['Messages'],
         Response: json['Response']);
  }

  CommonResponseEntity toEntity(){
    return CommonResponseEntity(
      isSuccess : IsSuccess,
      messages: messages,
      response: Response,
    );
  }

  
}