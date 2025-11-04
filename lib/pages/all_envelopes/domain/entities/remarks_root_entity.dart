import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/remarks_response_entity.dart';

class RemarksRootEntity {
  final bool isSuccess;
  final List<String> messages;
  final dynamic errorcode;
  final RemarksResponseEntity? remarksResponseEntity;

  RemarksRootEntity({required this.isSuccess, required this.errorcode, required this.messages, required this.remarksResponseEntity});

  RemarksRootEntity copyWith({
      required final bool isSuccess,
      required final List<String> messages,
      required final int errorCode,
      final RemarksResponseEntity? remarksResponseEntity = null,
  }){
    return RemarksRootEntity(
      isSuccess: isSuccess, 
      messages: messages, 
      errorcode: errorCode,
      remarksResponseEntity: remarksResponseEntity
      );
  }

  

}