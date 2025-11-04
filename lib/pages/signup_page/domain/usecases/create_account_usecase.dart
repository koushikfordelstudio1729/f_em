import 'package:em_signer_flutter/pages/signup_page/domain/entities/create_account_response.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/repositories/create_account_repository.dart';

class CreateAccountUsecase {
  final CreateAccountRepository _repository;

  CreateAccountUsecase(this._repository);

  Future<CreateAccountResponse> call(
      String name, String email, String password, String dataRegion) async {
    return await _repository.createAccountWithEmailAndPassword(name, email, password, dataRegion);
  }
}
