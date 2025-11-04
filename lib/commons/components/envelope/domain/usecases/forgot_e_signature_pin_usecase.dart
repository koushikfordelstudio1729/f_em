import '../entities/forgot_e_signature_pin_entity.dart';
import '../repositories/envelope_repository.dart';

class ForgotESignaturePinUsecase {
  final GlobalEnvelopeRepository _envelopeRepository;

  ForgotESignaturePinUsecase(this._envelopeRepository);

  Future<ForgotESignaturePinEntity> call() async {
    return _envelopeRepository.forgotPin();
  }
}