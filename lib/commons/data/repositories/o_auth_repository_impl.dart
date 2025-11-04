import 'dart:io';

import 'package:aad_oauth/aad_oauth.dart';
import 'package:aad_oauth/model/config.dart';
import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/commons/data/datasources/centralized_datasource.dart';
import 'package:em_signer_flutter/commons/domain/repositories/o_auth_repository.dart';
import 'package:em_signer_flutter/commons/environment/global_environment.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';

class OAuthRepositoryImpl extends OAuthRepository {
  final GoogleSignIn googleSignIn;
  final CentralizedDatasource centralizedDatasource;
  final GlobalKey<NavigatorState> navigatorKey;
  late AadOAuth oauth;
  bool _isAuthInProgress = false;
  bool _isOAuthInitialized = false;

  // New Scope for NBF App

  OAuthRepositoryImpl(this.googleSignIn, this.centralizedDatasource,
      {required this.navigatorKey}) {
    _initializeWithEmptyEmail();
    // Then asynchronously update with email
    _initializeWithEmail();
    // Initialize Microsoft OAuth configuration
  }
  Future<void> _ensureOAuthInitialized() async {
    if (!_isOAuthInitialized) {
      await _initializeWithEmail();
    }
  }

  Future<void> _initializeWithEmail() async {
    try {
      CentralizedLocalStorageService _storageService =
          CentralizedLocalStorageService();

      String email = await _storageService.getData('EMAIL') ?? "";
      await Future.delayed(const Duration(milliseconds: 500));
      if (GlobalEnvironment.apiBaseUrl
              .contains('https://Mobapi.emSigner.com') ||
          GlobalEnvironment.apiBaseUrl.contains('https://api.emsigner.com')) {
        final Config config = Config(
          tenant: AppConstants.tenantId,
          clientId: AppConstants.clientId,
          scope: AppConstants.microsoftScope,
          redirectUri: AppConstants.redirectUri,
          navigatorKey: navigatorKey,
          loginHint: email,
        );
        oauth = AadOAuth(config);
      } else {
        final Config config = Config(
          tenant: AppConstants.tenantId,
          clientId: AppConstants.QA_clientId,
          scope: AppConstants.QA_microsoftScope,
          redirectUri: AppConstants.redirectUri,
          navigatorKey: navigatorKey,
          loginHint: email,
        );
        oauth = AadOAuth(config);
      }
      _isOAuthInitialized = true;
    } catch (e) {
      print('Error initializing OAuth with email: $e');
    }
  }

  void _initializeWithEmptyEmail() {
    if (GlobalEnvironment.apiBaseUrl.contains('https://Mobapi.emSigner.com') ||
        GlobalEnvironment.apiBaseUrl.contains('https://api.emsigner.com')) {
      final Config config = Config(
        tenant: AppConstants.tenantId,
        clientId: AppConstants.clientId,
        scope: AppConstants.microsoftScope,
        redirectUri: AppConstants.redirectUri,
        navigatorKey: navigatorKey,
        loginHint: "", // Empty initially
      );
      oauth = AadOAuth(config);
    } else {
      final Config config = Config(
        tenant: AppConstants.tenantId,
        clientId: AppConstants.QA_clientId,
        scope: AppConstants.QA_microsoftScope,
        redirectUri: AppConstants.redirectUri,
        navigatorKey: navigatorKey,
        loginHint: "", // Empty initially
      );
      oauth = AadOAuth(config);
    }
  }

  /// Google OAuth Authentication
  @override
  Future<String> generateAccessTokenFromGoogleOAuth() async {
    try {
      print('Starting Google Sign In process...');

      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        throw Exception('Sign in aborted by user');
      }

      print('Google User Info:');
      print('Email: ${googleUser.email}');
      print('ID: ${googleUser.id}');
      print('Display Name: ${googleUser.displayName}');
      print('Server Auth Code: ${googleUser.serverAuthCode}');

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      print('Authentication Info:');
      print('Platform: ${Platform.isIOS ? "iOS" : "Android"}');
      print('Email: ${googleUser.email}');
      print('ID: ${googleUser.id}');
      print('Access Token Available: ${googleAuth.accessToken != null}');
      print('ID Token Available: ${googleAuth.idToken != null}');

      if (googleAuth.idToken == null) {
        throw Exception('No ID token found');
      }

      return googleAuth.idToken!;
    } on PlatformException catch (e) {
      print('Google Sign-In PlatformException:');
      print('Code: ${e.code}');
      print('Message: ${e.message}');
      print('Details: ${e.details}');
      throw Exception('Google Sign-In failed: ${e.message}');
    } catch (error) {
      print('Google Sign-In unexpected error: $error');
      throw Exception('Google Sign-In failed: $error');
    }
  }

  /// Microsoft OAuth Authentication (Updated for NBF API)
  @override
  Future<String> generateAccessTokenFromMicrosoftOAuth() async {
    await _ensureOAuthInitialized();
    if (_isAuthInProgress) {
      throw Exception('Authentication is already in progress. Please wait.');
    }

    try {
      _isAuthInProgress = true;
      print('Starting Microsoft Sign In process...');
      await oauth.logout();

      // Login using aad_oauth package
      await oauth.login();
      print('Login successful, fetching Access Token...');

      // Get the Access Token instead of ID Token
      final String? accessToken = await oauth.getAccessToken();

      if (accessToken == null) {
        throw Exception('No Access Token found in response');
      }
      print('Microsoft Access key is $accessToken');
      print('Access Token successfully obtained');
      return accessToken;
    } catch (error) {
      print('Microsoft Sign-In unexpected error: $error');
      throw Exception('Microsoft Sign-In failed: $error');
    } finally {
      _isAuthInProgress = false;
    }
  }

  /// Fetches the Microsoft OAuth access token with NBF scope
  Future<String?> getMicrosoftAccessToken() async {
    try {
      print('Fetching Microsoft access token with scope "access_as_user"...');

      String? accessToken = await oauth.getAccessToken();

      if (accessToken == null) {
        print('Access token is null');
        return null;
      }

      print('Access Token successfully obtained');
      return accessToken;
    } catch (error) {
      print('Error getting Microsoft access token: $error');
      return null;
    }
  }

  void gettheEmail() async {
    CentralizedLocalStorageService _storageService;

    _storageService = CentralizedLocalStorageService();
    String email = await _storageService.getData('EMAIL');
    if (GlobalEnvironment.apiBaseUrl.contains('https://Mobapi.emSigner.com') ||
        GlobalEnvironment.apiBaseUrl.contains('https://api.emsigner.com')) {
      final Config config = Config(
        tenant: AppConstants.tenantId,
        clientId: AppConstants.clientId,
        scope: AppConstants.microsoftScope,
        redirectUri: AppConstants.redirectUri,
        navigatorKey: navigatorKey,
        loginHint: email,
      );
      oauth = AadOAuth(config);
    } else {
      final Config config = Config(
        tenant: AppConstants.tenantId,
        clientId: AppConstants.QA_clientId,
        scope: AppConstants.QA_microsoftScope,
        redirectUri: AppConstants.redirectUri,
        navigatorKey: navigatorKey,
        loginHint: email,
      );
      oauth = AadOAuth(config);
    }
  }
}
