import 'package:em_signer_flutter/commons/components/add_signature/data/datasources/add_signature_datasource.dart';
import 'package:em_signer_flutter/commons/components/add_signature/data/models/get_esign_status_response_model.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/v3_otp_response_entity.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/repositories/add_signature_repository.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/perform_esign_v3_dto.dart';

class AddSignatureRepositoryImpl extends AddSignatureRepository {
  final AddSignatureDatasource _addSignatureDatasource;

  AddSignatureRepositoryImpl(this._addSignatureDatasource);

  @override
  Future<V3OtpResponseEntity> sendOtp(
      String signerId, String txnid, String rescode) async {
    return (await _addSignatureDatasource.getOtpForResign(
            signerId, txnid, rescode))
        .toEntity();
  }

  @override
  Future<bool> performEsignV3(PerformEsignV3Dto dto) async {
    try {
      final response = await _addSignatureDatasource.performEsignV3(dto);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<GetEsignStatusResponseModel> getSignStatusForV2(
      String transactionNumber) async {
    try {
      final response =
          await _addSignatureDatasource.getEsignStatusForV2(transactionNumber);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<String>> getMySignature() async {
    try {
      final response = await _addSignatureDatasource.getMyLatestSignatures();
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
