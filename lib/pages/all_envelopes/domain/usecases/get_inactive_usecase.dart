import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

import '../entities/envelope_data_entity.dart';

class GetInactiveUsecase {
  final HomePageRepository _repository;

  GetInactiveUsecase(this._repository);

Future<List<EnvelopeDataEntity>> call(int pageSize, int pageNumber, String selectedYear,String inactiveDate,String categoryName,
String startDate,String endDate,String docOwner,String expiryStartDate,String expiryEndDate,String inactiveEndDate){
  return _repository.getInactiveEnvelopes(pageSize, pageNumber, selectedYear,inactiveDate,categoryName,
  startDate,endDate,docOwner,expiryStartDate,expiryEndDate,inactiveEndDate);
}

}
