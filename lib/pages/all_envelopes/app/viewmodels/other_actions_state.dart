import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_details_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/validation_report_response_entity.dart';

class OtherActionsState {

  final bool isLoading;
  final CommonResponseEntity? responseEntity;
  final ValidationReportResponseEntity? validationReportEntity;
  final int? documentId;
  final onStatusSelected;
  final EnvelopeDetailsEntity? envelopeDetailsEntity;
  
  OtherActionsState({
      this.isLoading= false, 
      this.documentId,
      this.responseEntity,
      this.validationReportEntity,
      this.onStatusSelected,
      this.envelopeDetailsEntity,
    });
  OtherActionsState copyWith({
    final int? documentId,
    final isLoading,
    final responseEntity,
    final validationReportEntity,
    final onStatusSelected,
    final EnvelopeDetailsEntity? envelopeDetailsEntity,

  }){
    return OtherActionsState(
      documentId: documentId??this.documentId,
        isLoading : isLoading?? this.isLoading,
        responseEntity : responseEntity,
        validationReportEntity: validationReportEntity,
        onStatusSelected: onStatusSelected,
        envelopeDetailsEntity: envelopeDetailsEntity,
    );
  }


}