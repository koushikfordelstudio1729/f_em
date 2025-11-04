import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

class GetCompletedUsecase {
  final HomePageRepository _repository;
  GetCompletedUsecase(this._repository);

  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, 
  String selectedYear,String docOwner,String startDate,String categoryName,
  String endDate,String completedStartDate,String completedEndDate,String expiryStartDate,String expiryEndDate) async{
    return _repository.getCompletedEnvelopes(pageSize, currentPage, selectedYear,docOwner,startDate,categoryName,
    endDate,completedStartDate,completedEndDate,expiryStartDate,expiryEndDate);
  }
}
