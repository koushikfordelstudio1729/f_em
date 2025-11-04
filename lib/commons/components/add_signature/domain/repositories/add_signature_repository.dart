import 'package:em_signer_flutter/commons/components/add_signature/data/models/get_esign_status_response_model.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/v3_otp_response_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/perform_esign_v3_dto.dart';

abstract class AddSignatureRepository {
  Future<V3OtpResponseEntity> sendOtp(
      String signerId, String txnid, String rescode);

  Future<bool> performEsignV3(PerformEsignV3Dto dto);

  Future<GetEsignStatusResponseModel> getSignStatusForV2(
      String transactionNumber);

  Future<List<String>> getMySignature();
}
