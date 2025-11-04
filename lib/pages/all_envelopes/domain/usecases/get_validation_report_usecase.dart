import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/validation_report_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class GetValidationReportUsecase {
  final OtherActionsRepository _repository;
  GetValidationReportUsecase(this._repository);

  Future<ValidationReportResponseEntity> call(String  documentId){
    return _repository.getValidationReport(documentId);
  }
}