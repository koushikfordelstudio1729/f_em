import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/v3_otp_response_entity.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/repositories/add_signature_repository.dart';

class SendOtpUsecase {
  final AddSignatureRepository _addSignatureRepository;

  SendOtpUsecase(this._addSignatureRepository);

  Future<V3OtpResponseEntity> call(
      String signerId, String txnid, String rescode) async {
    return await _addSignatureRepository.sendOtp(signerId, txnid, rescode);
  }
}
