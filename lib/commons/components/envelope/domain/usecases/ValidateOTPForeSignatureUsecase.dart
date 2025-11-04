import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';

class Validateotpforesignatureusecase {
  final GlobalEnvelopeRepository _envelopeRepository;

  Validateotpforesignatureusecase(this._envelopeRepository);

  Future<bool> call(String otp) async{
    return _envelopeRepository.validateOtpForSignature(otp);
  }
}