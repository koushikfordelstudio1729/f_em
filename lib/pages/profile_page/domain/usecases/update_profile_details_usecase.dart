import 'package:em_signer_flutter/pages/profile_page/domain/repositories/profile_details_repositories.dart';

class UpdateProfileDetailsUsecase {

  final ProfileDetailsRepository _profileDetailsRepository;
  
  UpdateProfileDetailsUsecase(this._profileDetailsRepository);

  Future<String> call( Map<String, dynamic>? updatedProfileDetails) async {
    final result = await _profileDetailsRepository.updateProfileDetails(updatedProfileDetails);
    return result;
  }
  
}