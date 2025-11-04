import 'package:em_signer_flutter/commons/components/envelope_details_form/data/datasources/envelope_details_datasource.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/domain/repositories/envelope_details_form_repository.dart';

class EnvelopeDetailsFormRepositoryImpl
    implements EnvelopeDetailsFormRepository {
  final EnvelopeDetailsDatasource _datasource;

  EnvelopeDetailsFormRepositoryImpl(this._datasource);

  @override
  Future<bool> getReferenceNumberExists(String referenceNumber) async {
    try {
      return await _datasource.getReferenceNumberExists(referenceNumber);
    } catch (e) {
      return false;
    }
  }
}
