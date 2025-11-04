import 'package:em_signer_flutter/pages/signup_page/domain/entities/create_account_response.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/repositories/create_account_repository.dart';

class SignUpWithMicrosoftOAuthUsecase {
  final CreateAccountRepository repository;

  SignUpWithMicrosoftOAuthUsecase(this.repository);

  Future<CreateAccountResponse> call() async {
    return await repository.signUpWithMicrosoftOAuth();
  }
}
