import 'package:em_signer_flutter/pages/signup_page/domain/entities/create_account_response.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/entities/disposable_email_response.dart';

abstract class CreateAccountRepository {
  Future<CreateAccountResponse> createAccountWithEmailAndPassword(
    String name,
    String email,
    String password,
    String dataRegion,
  );

  Future<CreateAccountResponse> signUpWithGoogleOAuth();
  Future<CreateAccountResponse> signUpWithMicrosoftOAuth();
  Future<DisposableEmailResponse> checkDisposableEmail(String email);
}
