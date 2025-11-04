
import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_settings_entity.dart';

abstract class ChangePasswordRepository {

Future<ChangePasswordSettingsEntity> fetchChangePwdSettings(String email);
Future<ChangePasswordEntity> changePassword(String email, String currentPassword, String newPassword);

}