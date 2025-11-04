import 'package:em_signer_flutter/commons/data/models/login_response.dart';
import 'package:em_signer_flutter/commons/domain/entities/token_entity.dart';
import 'package:em_signer_flutter/pages/login_page/domain/repositories/login_repository.dart';

class SignInWithMicrosoftOAuthUsecase {
  final LoginRepository repository;

  SignInWithMicrosoftOAuthUsecase(this.repository);

  Future<LoginResponse> call(String? accessToken) async {
    return await repository.loginWithMicrosoftOAuth(accessToken!);
  }
}
