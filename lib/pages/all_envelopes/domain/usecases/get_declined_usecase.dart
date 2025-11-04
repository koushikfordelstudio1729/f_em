import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

import '../entities/envelope_data_entity.dart';

class GetDeclinedUsecase {
  final HomePageRepository _repository;
  GetDeclinedUsecase(this._repository);

  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedyear,
  String declinedDate,String declinedBy,String catergoryName,String declinedEndDate,String expiryStartDate,String expiryEndDate,String endDate,String startDate,String docOwner) async{
    return _repository.getDeclinedEnvelopes(pageSize, currentPage, selectedyear,declinedDate,declinedBy,catergoryName,
    declinedEndDate,expiryStartDate,expiryEndDate,endDate,startDate,docOwner);
  }
}