

import 'package:em_signer_flutter/pages/profile_page/data/datasources/change_password_datasoruce.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_settings_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/repositories/change_password_repository.dart';



class  ChangePasswordRepositoryImpl extends ChangePasswordRepository{
  final ChangePasswordDatasoruce datasoruce;

  ChangePasswordRepositoryImpl(this.datasoruce);
  
  @override
  Future<ChangePasswordSettingsEntity> fetchChangePwdSettings(String email) async {
    final passwordSetting = await datasoruce.getPasswordSettings(email);
    return passwordSetting.toEntity();
  }

    @override
  Future<ChangePasswordEntity> changePassword(
      String email, String currentPassword, String newPassword) async {
    try {
      final response = await datasoruce.changePassword(email, currentPassword, newPassword);

      return response.toEntity();
    } catch (e) {
      throw Exception('Failed to change password. Please try again.');
    }
  }

}

