

import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/repositories/change_password_repository.dart';

class ChangePasswordUsecase {
  final ChangePasswordRepository _repository;

  ChangePasswordUsecase(this._repository);

  Future<ChangePasswordEntity> call(
      {required String email, required String currentPassword, required String newPassword}) async {
    return await _repository.changePassword(
        email, currentPassword, newPassword);
  }
}
