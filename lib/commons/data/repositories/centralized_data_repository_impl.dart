import 'package:em_signer_flutter/commons/data/models/user_model.dart';
import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/domain/repositories/centralized_data_repository.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

import '../../utils/services/centralized_local_storage_service.dart';
import '../datasources/centralized_datasource.dart';

class CentralizedDataRepositoryImpl implements CentralizedDataRepository {
  final CentralizedDatasource datasource;
  final CentralizedLocalStorageService localStorageService;
  final Logger _logger = Logger();

  // The keys where the token and user are stored in local storage
  static const String userStorageKey = 'user_profile';

  CentralizedDataRepositoryImpl({
    required this.datasource,
    required this.localStorageService,
  });

  /// Fetch the auth token from the locally stored user profile.
  /// If no token is found, it returns null.
  Future<String?> getAuthToken({bool forceRemote = false}) async {
    try {
      final localUserJson = await localStorageService.getData(userStorageKey);
      // If user profile exists and forceRemote is false, return the token from local storage
      if (localUserJson != null && !forceRemote) {
        final Map<String, dynamic> typedJson =
            convertToStringDynamicMap(localUserJson);

        final userModel = UserModel.fromJson(typedJson);
        return userModel.token?.authToken;
      }

      throw Exception('Error fetching auth token!');
    } catch (e) {
      print('Error fetching auth token: $e');
      return null;
    }
  }

  /// Logs out the user by deleting the token from local storage.
  @override
  Future<void> logout() async {
    try {
      await localStorageService.saveData('selectedRegion', '');
      await localStorageService.deleteData(userStorageKey);
      _logger.i('User logged out successfully.');
    } catch (e) {
      _logger.e('Error during logout: $e');
      throw Exception('Failed to log out. Please try again.');
    }
  }

  /// Resets the password for the given email.
  /// If the password reset is successful, it returns true.
  /// If the password reset fails, it throws an exception.
  @override
  Future<bool> resetPassword(String email) async {
    try {
      final response = await datasource.resetPassword(email);
      return response;
    } catch (e) {
      _logger.e('Error resetting password for $email: $e');
      throw Exception('Failed to reset password. Please try again.');
    }
  }

  /// Changes the password for the given email.
  /// If the password change is successful, it returns true.
  /// If the password change fails, it throws an exception.
  @override
  Future<bool> changePassword(
      String email, String currentPassword, String newPassword) async {
    try {
      final response =
          await datasource.changePassword(email, currentPassword, newPassword);
      return response;
    } catch (e) {
      _logger.e('Error changing password for $email: $e');
      throw Exception('Failed to change password. Please try again.');
    }
  }

  /// Fetches the user profile from the datasource and stores it in local storage.
  /// If the user is already stored in local storage, it returns the user entity.
  /// If the user is not found in local storage, it fetches the user profile from the datasource.
  @override
  Future<UserEntity> getUserProfile() async {
    try {
      final userJson = await localStorageService.getData(userStorageKey);
      UserEntity? userEntity;
      UserModel? userModel;

      print('GetUserProfile - UserJson from storage: $userJson');

      // If user is found in local storage, return it
      if (userJson != null) {
        final Map<String, dynamic> typedJson =
            convertToStringDynamicMap(userJson);

        try {
          userModel = UserModel.fromJson(typedJson);
          userEntity = userModel.toEntity();
          return userEntity;
        } catch (e) {
          print('Error parsing stored user data: $e');
        }
      }

      print('Fetching fresh user profile from API');
      userModel = await datasource.getUserProfile();
      userEntity = userModel.toEntity();

      print('UserModel from API: $userModel');
      print('UserEntity converted: $userEntity');

      // Store the latest data
      await localStorageService.saveData(userStorageKey, userModel.toJson());

      return userEntity;
    } catch (e) {
      print('Error in getUserProfile: $e');
      rethrow;
    }
  }

  @override
  Future<List<DataRegionEntity>> getDataRegions(String? email) async {
    try {
      final dataRegionModels = await datasource.getDataRegions(email);
      return dataRegionModels.map((model) => model.toEntity()).toList();
    } catch (e) {
      rethrow; // Preserve the original exception
    }
  }

  @override
  Future<List<HsmCertificateEntity>> getHsmCertificates() async {
    final certificates = await datasource.getHsmCertificates();
    return certificates.map((model) => model.toEntity()).toList();
  }

  @override
  Future<bool> setHsmCertificatePin(
      HsmCertificateEntity hsmCertificate, String pin) async {
    return await datasource.setHsmCertificatePin(hsmCertificate, pin);
  }

  @override
  Future<bool> validteHsmCertificatePin(
      HsmCertificateEntity hsmCertificate, String pin) async {
    return await datasource.validateHsmCertificatePin(hsmCertificate, pin);
  }
}
