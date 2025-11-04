import '../../../../commons/components/envelope/data/models/e_sign_params_dto.dart';
import '../../../home_page/domain/repositories/home_page_repository.dart';
import '../entities/common_response_entity.dart';

class BulkeSignUsecase {
  final HomePageRepository _homePageRepository;
   BulkeSignUsecase (this._homePageRepository);
  Future<CommonResponseEntity> call(List<Map<String, dynamic>> workflowDetails, ESignParamsDto dto) async{
    return _homePageRepository.bulkeSign(workflowDetails, dto);
  }
}