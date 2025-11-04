import 'package:em_signer_flutter/commons/components/envelope/data/datasource/envelope_datasource.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/initiate_envelope_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_request_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/file_data_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/uploaded_document_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';

import '../../domain/entities/forgot_e_signature_pin_entity.dart';
import '../datasource/forgot_e_signature_pin_model.dart';

class GlobalEnvelopeRepositoryImpl extends GlobalEnvelopeRepository {
  final GlobalEnvelopeDatasource _datasource;

  GlobalEnvelopeRepositoryImpl(this._datasource);

  @override
  Future<InitiateEnvelopeResponseEntity> initiateOnlineFlexiform(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos,
      {bool isDraft = false}) async {
    final updatedDtos = initiateEnvelopeDtos
        .map(
          (dto) => dto.copyWith(
            authModeForEsignV2: 0,
            esignVersion: 0,
            saveToDrafts: isDraft,
          ),
        )
        .toList();
    return (await _datasource.initiateOnlineFlexiform(updatedDtos,
            saveToDrafts: isDraft))
        .toEntity();
  }

  @override
  Future<List<UploadedDocumentEntity>> uploadDocuments(
      List<DocumentUploadDto> documentUploadDtos) async {
    final response = await _datasource.uploadDocuments(documentUploadDtos);
    return response.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<FileDataModel>> getFileDataByDocumentId(int documentId) async {
    final response = await _datasource.getFileDataByDocumentId(documentId);
    print('Repo - $response');
    return response;
  }

  @override
  Future<ForgotESignaturePinEntity> forgotPin() async {
    final response = await _datasource.forgotPin();
    return response.toEntity();
  }

  @override
  Future<bool> validateOtpForSignature(String otp) async {
    return await _datasource.validateOTPForeSignaturePIN(otp);
  }

  @override
  Future<InitiateEnvelopeResponseEntity> initiateOnlineFlexiformForV2(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos) async {
    final updatedDtos = initiateEnvelopeDtos
        .map(
          (dto) => dto.copyWith(
            authModeForEsignV2: null,
            esignVersion: 2,
            saveToDrafts: false,
          ),
        )
        .toList();
    return (await _datasource.initiateOnlineFlexiform(updatedDtos,
            saveToDrafts: false))
        .toEntity();
  }

  @override
  Future<InitiateEnvelopeResponseEntity> initiateOnlineFlexiformForV3(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos) async {
    final updatedDtos = initiateEnvelopeDtos
        .map(
          (dto) => dto.copyWith(
            authModeForEsignV2: null,
            esignVersion: 3,
            saveToDrafts: false,
          ),
        )
        .toList();
    return (await _datasource.initiateOnlineFlexiform(updatedDtos,
            saveToDrafts: false))
        .toEntity();
  }

  @override
  Future<String> mergeDocuments(
      MergeDocumentRequestDto mergeDocumentDto) async {
    return await _datasource.mergeDocuments(mergeDocumentDto);
  }

  @override
  Future<bool> setESignaturePin(String pin) {
    return _datasource.setESignaturePin(pin);
  }
}
