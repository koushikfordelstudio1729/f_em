import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/data/datasources/centralized_datasource.dart';
import 'package:em_signer_flutter/commons/data/models/login_response.dart';
import 'package:em_signer_flutter/commons/data/models/user_model.dart';
import 'package:em_signer_flutter/commons/domain/entities/login_modes_entity.dart';
import 'package:em_signer_flutter/commons/domain/repositories/o_auth_repository.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/pages/login_page/data/datasources/login_datasource.dart';
import 'package:em_signer_flutter/pages/login_page/domain/entities/change_password_response.dart';
import 'package:em_signer_flutter/pages/login_page/domain/repositories/login_repository.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_settings_entity.dart';
import 'package:logger/logger.dart';

import '../../domain/entities/login_with_mobile_otp_entity.dart';

class LoginRepositoryImpl extends LoginRepository {
  final LoginDatasource _datasource;
  final CentralizedDatasource centralizedDatasource;
  final CentralizedLocalStorageService localStorageService;
  final OAuthRepository _oAuthRepository;
  final Logger _logger = Logger();

  static const String userStorageKey = 'user_profile';

  LoginRepositoryImpl(
    this._datasource,
    this._oAuthRepository,
    this.localStorageService,
    this.centralizedDatasource,
  );

  @override
  Future<LoginResponse> logintoAccount(String email, String password,
      {bool forceRemote = false}) async {
    try {
      final loginResponse =
          await _datasource.loginWithEmailAndPassword(email, password);

      if (loginResponse.response.authToken.isNotEmpty) {
        final UserModel emptyUserModel =
            UserModel(token: loginResponse.response);

        await localStorageService.saveData(
            userStorageKey, emptyUserModel.toJson());

        final userModel = await centralizedDatasource.getUserProfile();

        final updatedUserModel =
            userModel.copyWith(token: loginResponse.response);

        await localStorageService.saveData(
            userStorageKey, updatedUserModel.toJson());

        print('UpdatedUserModel JSON - ${updatedUserModel.toJson()}');

        return loginResponse;
      }

      return loginResponse;
    } on CustomException {
      await localStorageService.deleteData(userStorageKey);
      rethrow;
    } catch (e) {
      await localStorageService.deleteData(userStorageKey);
      _logger.e('Error during login process: $e');

      throw CustomException(
        message: 'Login failed: ${e.toString()}',
        type: CustomErrorType.generic,
      );
    }
  }

  @override
  Future<LoginResponse> validateOtp(String email, String otp) async {
    try {
      final loginResponse =
          await _datasource.twoFactorAuthenticationWithOtp(email, otp);

      final UserModel emptyUserModel = UserModel(token: loginResponse.response);

      await localStorageService.saveData(
          userStorageKey, emptyUserModel.toJson());

      final userModel = await centralizedDatasource.getUserProfile();

      final updatedUserModel =
          userModel.copyWith(token: loginResponse.response);

      await localStorageService.saveData(
          userStorageKey, updatedUserModel.toJson());

      print('UpdatedUserModel JSON - ${updatedUserModel.toJson()}');

      return loginResponse;
    } on CustomException {
      await localStorageService.deleteData(userStorageKey);
      rethrow;
    } catch (e) {
      await localStorageService.deleteData(userStorageKey);
      _logger.e('Error during login process: $e');

      throw CustomException(
        message: 'Login failed: ${e.toString()}',
        type: CustomErrorType.generic,
      );
    }
  }

  @override
  Future<LoginModesEntity> getLoginModes(
      String? email, String? selectedRegion) async {
    final loginModes = await _datasource.getLoginModes(email, selectedRegion);
    return loginModes.toEntity();
  }

  @override
  Future<LoginResponse> loginWithGoogleOAuth(String? accessToken) async {
    try {
      if (accessToken == null || accessToken.isEmpty) {
        accessToken =
            await _oAuthRepository.generateAccessTokenFromGoogleOAuth();
      }

      print('Access Token - $accessToken');

      final LoginResponse loginResponse =
          await _datasource.loginWithGoogleAccessToken(accessToken!);

      print('Login Response - ${loginResponse.response}');
      if (loginResponse.isSuccess &&
          loginResponse.messages[0].contains('OTP has been sent')) {
        return loginResponse;
      }

      final UserModel emptyUserModel = UserModel(token: loginResponse.response);

      await localStorageService.saveData(
          userStorageKey, emptyUserModel.toJson());

      final userModel = await centralizedDatasource.getUserProfile();

      print('User Model - ${userModel.toJson()}');

      final updatedUserModel =
          userModel.copyWith(token: loginResponse.response);
      await localStorageService.saveData(
          userStorageKey, updatedUserModel.toJson());

      return loginResponse;
    } on CustomException {
      print(
          'CustomException Occured in loginWithGoogleOAuth in LoginRepositoryImpl');
      rethrow;
    } catch (e) {
      _logger.e('Error during login process: $e');

      throw CustomException(
        message: 'Login failed: ${e.toString()}',
        type: CustomErrorType.generic,
      );
    }
  }

  @override
  Future<LoginResponse> loginWithMicrosoftOAuth(String? accessToken) async {
    try {
      CentralizedLocalStorageService _locationStorageService;

      _locationStorageService = CentralizedLocalStorageService();
      if (accessToken == null || accessToken.isEmpty) {
        accessToken =
            await _oAuthRepository.generateAccessTokenFromMicrosoftOAuth();
      }

      if (accessToken!.isEmpty) {
        throw CustomException(
          message: 'Failed to obtain Microsoft access token',
          type: CustomErrorType.auth,
        );
      }

      // Send the token to your backend and get login response
      final LoginResponse loginResponse =
          await _datasource.loginWithMicrosoftAccessToken(accessToken);

      // Create empty user model with just the token
      final UserModel emptyUserModel = UserModel(token: loginResponse.response);

      // Save the initial token data
      await localStorageService.saveData(
          userStorageKey, emptyUserModel.toJson());

      // Fetch the complete user profile using the token
      final userModel = await centralizedDatasource.getUserProfile();

      // Update the user model with the token and save it
      final updatedUserModel =
          userModel.copyWith(token: loginResponse.response);
      await localStorageService.saveData(
          userStorageKey, updatedUserModel.toJson());

      // Return the token entity with the user ID
      return loginResponse;
    } on DioException catch (e) {
      _logger.e('Network Error: ${e.message}');
      throw CustomException(
        message: 'Microsoft authentication failed: ${e.message}',
        type: CustomErrorType.auth,
      );
    } on CustomException catch (e) {
      // Re-throw custom exceptions as they are
      _logger.e('Custom Error: ${e.message}');
      throw e;
    } catch (e) {
      _logger.e('Error during login process: $e');

      throw CustomException(
        message: 'Login failed: ${e.toString()}',
        type: CustomErrorType.generic,
      );
    }
  }

  @override
  Future<ChangePasswordResponse> changePasswordWhileLogin(
      String emailId, String currentPassword, String newPassword) async {
    try {
      final response = await _datasource.changePasswordWhileLogin(
          emailId, currentPassword, newPassword);
      return response;
    } catch (e) {
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  @override
  Future<bool> forgotPassword(String emailId) async {
    try {
      final response = await _datasource.forgotPassword(emailId);
      return response;
    } catch (e) {
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  @override
  Future<LoginWithMobileOTPEntity> loginWithMobileOtp(String emailId) async {
    try {
      final response = await _datasource.loginWithMobileOtp(emailId);
      return response.toEntity();
    } catch (e) {
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  @override
  Future<ChangePasswordSettingsEntity> fetchChangePwdSettings(
      String email) async {
    try {
      final response = await _datasource.fetchChangePwdSettings(email);
      return response.toEntity();
    } catch (e) {
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  @override
  Future<LoginResponse> loginWithSubscriberIDP(String idpAccessToken) async {
    try {
      final response = await _datasource.loginWithSubscriberIDP(idpAccessToken);
      return response;
    } catch (e) {
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }
}
