import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

import '../entities/envelope_data_entity.dart';

class GetRecalledUsecase {
  final HomePageRepository _repository;
  GetRecalledUsecase(this._repository);

  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedYear,String recalledDate,String categoryName
  ,String startDate,String endDate,String docOwner,String recalledEndDate,String expiryStartDate,String expiryEndDate){
    return _repository.getReaclledEnvelopes(pageSize, currentPage, selectedYear,recalledDate,categoryName,
    startDate,endDate,docOwner,recalledEndDate,expiryStartDate,expiryEndDate,);
  }
}