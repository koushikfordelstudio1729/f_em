import '../../../home_page/domain/repositories/home_page_repository.dart';
import '../entities/envelope_data_entity.dart';

class GetNeedYourSignatureUsecase {

  final HomePageRepository _homePageRepository;
  GetNeedYourSignatureUsecase(this._homePageRepository);
  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedyear,String lastSignedBy,
  String docOwner,String startDate,String categoryName,String endDate,String expiryStartDate,String expiryEndDate)async{
    return _homePageRepository.getNeedYourSignatureEnvelopes(pageSize, currentPage, selectedyear,lastSignedBy,docOwner,
    startDate,categoryName,endDate,expiryStartDate,expiryEndDate);
  }

}