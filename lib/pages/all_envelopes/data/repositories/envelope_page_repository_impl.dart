import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/envelope_data_source.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/dashboard_summary_repository.dart';

class EnvelopePageRepositoryImpl extends DashboardSummaryRepository {
  final EnvelopeDataSource _envelopeDataSource;

  EnvelopePageRepositoryImpl(this._envelopeDataSource);

  @override
  Future<int> getDashboardSummary(String status, String selectedyear) async{
   final getSummaryCount = await _envelopeDataSource.getCountbyItsStatus(status, selectedyear);
   return getSummaryCount;
  }
}
