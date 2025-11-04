import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

import '../entities/envelope_data_entity.dart';

class GetVoidedUsecase {
  final HomePageRepository _homePageRepository;
  GetVoidedUsecase(this._homePageRepository);
  Future<List<EnvelopeDataEntity>> call(int pageSize, int currentPage, String selectedyear,String voidedDate,String categoryName) async{
    return _homePageRepository.getVoidedEnvelopes(pageSize, currentPage, selectedyear,voidedDate);
  }
}