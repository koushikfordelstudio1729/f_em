import 'package:em_signer_flutter/commons/components/envelope_details_form/domain/repositories/envelope_details_form_repository.dart';

class CheckReferenceNoExistsUsecase {
  final EnvelopeDetailsFormRepository _envelopeDetailsFormRepository;

  CheckReferenceNoExistsUsecase(this._envelopeDetailsFormRepository);

  Future<bool> call(String referenceNumber) async {
    return await _envelopeDetailsFormRepository
        .getReferenceNumberExists(referenceNumber);
  }
}
