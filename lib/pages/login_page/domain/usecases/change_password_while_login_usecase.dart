import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/repositories/change_password_repository.dart';

class Changepasswordwhileloginusecase {
  final ChangePasswordRepository _repository;

  Changepasswordwhileloginusecase(this._repository);

  Future<ChangePasswordEntity> call(
      String emailId, String currentPassword, String newPassword) async {
    return await _repository.changePassword(
        emailId, currentPassword, newPassword);
  }
}