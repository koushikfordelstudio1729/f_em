import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

class BulkSignUsecase {

  final HomePageRepository _homePageRepository;
   BulkSignUsecase (this._homePageRepository);
  Future<CommonResponseEntity> call(String signatureImage,List<Map<String, dynamic>> workflowDetails) async{
    return _homePageRepository.bulkSign(signatureImage,workflowDetails);
  }
  
}