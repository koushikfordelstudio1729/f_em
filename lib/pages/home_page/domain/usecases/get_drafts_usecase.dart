import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

import '../../../all_envelopes/domain/entities/envelope_data_entity.dart';

class GetDraftsUsecase {
  final HomePageRepository _repository;

  GetDraftsUsecase(this._repository);

  Future<List<EnvelopeDataEntity>> call(int pagesize, int currentPage, String selectedYear) async {
    return _repository.getDrafts( pagesize,  currentPage, selectedYear);
  }
}
