import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/dashboard_summary_repository.dart';

class GetNeedYourSignatureSummaryUsecase {
  final DashboardSummaryRepository _repository;

  GetNeedYourSignatureSummaryUsecase(this._repository);

  Future<int> call(String status, String selectedyear) {
    return _repository.getDashboardSummary(status, selectedyear);
  }
}
