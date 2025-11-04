import 'package:em_signer_flutter/commons/components/envelope/data/models/e_sign_params_dto.dart';

class PerformEsignV3Dto {
  final ESignParamsDto eSignParams;
  final int workflowId;

  PerformEsignV3Dto({
    required this.eSignParams,
    required this.workflowId,
  });

  Map<String, dynamic> toJson() {
    return {
      "eSignParams": eSignParams.toJson(),
      "WorkflowId": workflowId,
    };
  }
}
