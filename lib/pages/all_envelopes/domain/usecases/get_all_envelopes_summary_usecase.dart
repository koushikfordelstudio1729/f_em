import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/dashboard_summary_repository.dart';

class GetAllEnvelopesSummaryUsecase {
  final DashboardSummaryRepository _repository;

  GetAllEnvelopesSummaryUsecase(this._repository);

  Future<int> call(String status, String selectedYear){
    return _repository.getDashboardSummary(status, selectedYear);
  }
}
