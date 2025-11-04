import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

import '../entities/envelope_data_entity.dart';

class GetWaitingforothersUsecase {
  final HomePageRepository _repository;
  GetWaitingforothersUsecase(this._repository);

  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedYear,
  String newLastSignedBy,String docOwner,String startDate,String categoryName,String endDate,String expiryStartDate,String expiryEndDate) async{
    return _repository.getWaitingForOthersEnvelopes(pageSize, currentPage, selectedYear,newLastSignedBy,docOwner,startDate,categoryName,
    endDate,expiryStartDate,expiryEndDate);
  }

  
}