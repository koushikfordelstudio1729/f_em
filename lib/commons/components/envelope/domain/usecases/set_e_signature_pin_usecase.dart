import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';

class SetESignaturePinUsecase {
  final GlobalEnvelopeRepository _envelopeRepository;

  SetESignaturePinUsecase(this._envelopeRepository);

  Future<bool> call(String pin) async {
    return await _envelopeRepository.setESignaturePin(pin);
  }
}
