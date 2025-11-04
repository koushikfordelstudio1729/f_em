import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/repositories/profile_details_repositories.dart';

class GetCountryListUsecase {
    final ProfileDetailsRepository _profileDetailsRepository;
  
  GetCountryListUsecase(this._profileDetailsRepository);

  Future<List<CountryEntity>> call() async {
    final result = await _profileDetailsRepository.getCountryList();
    return result;
  }
}