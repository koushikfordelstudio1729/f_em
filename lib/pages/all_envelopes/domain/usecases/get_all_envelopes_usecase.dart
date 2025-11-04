import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

class GetAllEnvelopesUsecase {
  final HomePageRepository _repository;
  GetAllEnvelopesUsecase(this._repository);

  Future<List<AllEnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedYear,
  String categoryName,String startDate,String docOwner,String endDate,String expiryStartDate,String expiryEndDate) async{
    return _repository.getAllEnvelopes(pageSize, currentPage, selectedYear,categoryName,startDate,docOwner,endDate,expiryStartDate,expiryEndDate);
  }
}