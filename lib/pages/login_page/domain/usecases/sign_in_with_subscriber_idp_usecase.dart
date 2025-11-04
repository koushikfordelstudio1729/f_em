import 'package:em_signer_flutter/commons/data/models/login_response.dart';

import '../repositories/login_repository.dart';

class SignInWithSubscriberIDPUsecase {
  final LoginRepository repository;

  SignInWithSubscriberIDPUsecase(this.repository);
  Future<LoginResponse> call(String idpAccessToken) async {
    return await repository.loginWithSubscriberIDP(idpAccessToken);
  }

  
}