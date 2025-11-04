import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/initiate_envelope_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_request_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/file_data_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/forgot_e_signature_pin_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/uploaded_document_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';

abstract class GlobalEnvelopeRepository {
  Future<InitiateEnvelopeResponseEntity> initiateOnlineFlexiform(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos,
      {bool isDraft = false});

      Future<bool> validateOtpForSignature(String otp);

  Future<ForgotESignaturePinEntity> forgotPin();

  Future<InitiateEnvelopeResponseEntity> initiateOnlineFlexiformForV2(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos);

  Future<InitiateEnvelopeResponseEntity> initiateOnlineFlexiformForV3(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos);


  Future<List<UploadedDocumentEntity>> uploadDocuments(
      List<DocumentUploadDto> documentUploadDtos);

  Future<List<FileDataModel>> getFileDataByDocumentId(int documentId);

  Future<String> mergeDocuments(MergeDocumentRequestDto mergeDocumentDto);

  Future<bool> setESignaturePin(String pin);
  
}
