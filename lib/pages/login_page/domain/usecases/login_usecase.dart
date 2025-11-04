import 'package:em_signer_flutter/commons/data/models/login_response.dart';
import 'package:em_signer_flutter/pages/login_page/domain/repositories/login_repository.dart';

class LoginUsecase {
  final LoginRepository _repository;

  LoginUsecase(this._repository);

  Future<LoginResponse> call(
      String email, String password, String? dataRegion) async {
    return await _repository.logintoAccount(email, password);
  }
}
