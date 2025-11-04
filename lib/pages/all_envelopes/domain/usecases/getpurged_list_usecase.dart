import '../../../home_page/domain/repositories/home_page_repository.dart';
import '../entities/envelope_data_entity.dart';

class GetpurgedListUsecase {
  final HomePageRepository _homePageRepository;
  GetpurgedListUsecase(this._homePageRepository);
  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedYear,String purgedDate,String categoryName) async{
    return _homePageRepository.getPurgedEnvelopes(pageSize, currentPage, selectedYear,purgedDate,categoryName);
  }
}