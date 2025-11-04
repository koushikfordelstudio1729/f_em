import '../../../home_page/domain/repositories/home_page_repository.dart';
import '../entities/envelope_data_entity.dart';

class GetDraftsUsecase {
  final HomePageRepository _repository;
  GetDraftsUsecase(this._repository);

  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedyear)async{
    return _repository.getDrafts(pageSize, currentPage, selectedyear);
  }
}