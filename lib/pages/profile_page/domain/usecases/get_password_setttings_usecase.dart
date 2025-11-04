

import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_settings_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/repositories/change_password_repository.dart';

class GetPasswordSettingUsecase {
  final ChangePasswordRepository _changePasswordRepository;

  GetPasswordSettingUsecase(this._changePasswordRepository);

  Future<ChangePasswordSettingsEntity> call(String email) async{
   
   return await _changePasswordRepository.fetchChangePwdSettings(email);

  }


   

}