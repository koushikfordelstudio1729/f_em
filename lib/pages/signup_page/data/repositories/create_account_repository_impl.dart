import 'package:em_signer_flutter/commons/domain/repositories/o_auth_repository.dart';
import 'package:em_signer_flutter/pages/signup_page/data/datasources/create_account_datasource.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/entities/create_account_response.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/entities/disposable_email_response.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/repositories/create_account_repository.dart';
import 'package:flutter/material.dart';

class CreateAccountRepositoryImpl extends CreateAccountRepository {
  final CreateAccountDatasource _datasource;
  final OAuthRepository _oAuthRepository;

  CreateAccountRepositoryImpl(
    this._datasource,
    this._oAuthRepository,
  );

  Future<DisposableEmailResponse> checkDisposableEmail(String email) async {
    return await _datasource.checkDisposableEmail(email);
  }

  @override
  Future<CreateAccountResponse> createAccountWithEmailAndPassword(
      String name, String email, String password, String dataRegion) async {
    return await _datasource.createAccountWithEmailAndPassword(
      name,
      email,
      password,
      dataRegion,
    );
  }

  @override
  Future<CreateAccountResponse> signUpWithGoogleOAuth() async {
    try {
      print('=== Starting Google OAuth Signup Process ===');

      // Get token from OAuth repository
      final accessToken =
          await _oAuthRepository.generateAccessTokenFromGoogleOAuth();
      print('Successfully obtained Google OAuth token');

      // Attempt to create account
      print('Attempting to create account with Google token');
      final response =
          await _datasource.createAccountWithGoogleAccessToken(accessToken);

      // Log result
      print('Account creation attempt completed');
      print('Success: ${response.isSuccess}');
      if (!response.isSuccess) {
        print('Error Messages: ${response.messages.join(', ')}');
      }

      return response;
    } catch (e, stackTrace) {
      print('=== Error in signUpWithGoogleOAuth ===');
      print('Error: $e');
      print('Stack Trace: $stackTrace');
      rethrow;
    }
  }

  @override
  Future<CreateAccountResponse> signUpWithMicrosoftOAuth() async {
    try {
      final accessToken =
          await _oAuthRepository.generateAccessTokenFromMicrosoftOAuth();

      return await _datasource
          .createAccountWithMicrosoftAccessToken(accessToken);
    } catch (e) {
      rethrow;
    }
  }
}
