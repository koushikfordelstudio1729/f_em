import 'package:em_signer_flutter/pages/signup_page/domain/repositories/create_account_repository.dart';

import '../entities/disposable_email_response.dart';

class DisposableEmailUsecase {
  final CreateAccountRepository _repository;
  DisposableEmailUsecase(this._repository);

  Future<DisposableEmailResponse> call(String email) async{
    return await _repository.checkDisposableEmail(email);
  }
  
}