import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/dashboard_summary_repository.dart';

class GetPurgedSummaryUsecase {
  final DashboardSummaryRepository _repository;

  GetPurgedSummaryUsecase(this._repository);

  /// According to Clean Architecture, the function name inside any UseCase class should either be 'execute' or 'call'
  ///
  /// please do not use any other function names
  /// 
  Future<int> call(String status, String selectedYear){
    return _repository.getDashboardSummary(status, selectedYear);
  }
}
