import '../../../home_page/domain/repositories/home_page_repository.dart';
import '../entities/envelope_data_entity.dart';

class GetInactivelistUsecase {

  final HomePageRepository _homePageRepository;
  GetInactivelistUsecase(this._homePageRepository);
  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedyear,String inactiveDate,String categoryName,
  String startDate,String endDate,String docOwner,String expiryStartDate,String expiryEndDate,String inactiveEndDate) async{
    return _homePageRepository.getInactiveEnvelopes(pageSize, currentPage, selectedyear,inactiveDate,categoryName,
    startDate,endDate,docOwner,expiryStartDate,expiryEndDate,inactiveEndDate);
  }

}