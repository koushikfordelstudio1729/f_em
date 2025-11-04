import '../../../../utils/utils.dart';
import '../../domain/entities/forgot_e_signature_pin_entity.dart';

class ForgotESignaturePinModel {

  bool isSuccess;
  List<String> messages;
  int errorCode;
  int Response;

  ForgotESignaturePinModel({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.Response,
  });

  ForgotESignaturePinModel copyWith({
    bool? isSuccess,
    List<String>? messages,
    int? errorCode,
    int? Response,
  }) {
    return ForgotESignaturePinModel(
      isSuccess: isSuccess ?? this.isSuccess,
      messages: messages ?? this.messages,
      errorCode: errorCode ?? this.errorCode,
      Response: Response ?? this.Response,
    );
  } 

  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'messages': messages,
      'errorCode': errorCode,
      'Response': Response,
    };
  }
  factory ForgotESignaturePinModel.fromJson(Map<String, dynamic> json) {
    return ForgotESignaturePinModel(
      isSuccess: Utils.getValue<bool>(json, 'IsSuccess') ?? false,
      messages: (json['Messages'] as List<dynamic>).map((m) => m.toString()).toList(),
      
      errorCode: Utils.getValue<int>(json, 'ErrorCode') ?? 0,
      Response: Utils.getValue<int>(json, 'Response') ?? 0,
    );
  }

  ForgotESignaturePinEntity toEntity() {
    return ForgotESignaturePinEntity(
      isSuccess: isSuccess,
      messages: messages,
      errorCode: errorCode,
      Response: Response,
    );
  }

}