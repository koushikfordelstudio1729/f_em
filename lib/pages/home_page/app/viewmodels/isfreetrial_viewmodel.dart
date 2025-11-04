import 'package:em_signer_flutter/commons/data/repositories/centralized_data_repository_impl.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FreeTrialViewModel extends StateNotifier<bool?> {
  final CentralizedDataRepositoryImpl _centralizedDataRepositoryImpl;
  final CentralizedLocalStorageService _localStorageService;

  // The keys where the token and user are stored in local storage

  FreeTrialViewModel(
      this._centralizedDataRepositoryImpl, this._localStorageService)
      : super(null) {
    loadFreeTrialViewState();
  }

  Future<void> loadFreeTrialViewState() async {
    try {
      final UserEntity userEntity =
          await _centralizedDataRepositoryImpl.getUserProfile();
      bool isFreeTrial = true;

      print('UserModel from storage: ${userEntity.planName?.toLowerCase()}');

      // Check if the plan is "Free trial"

      if (userEntity.planName?.toLowerCase() == 'free trial') {
        print('Free trial plan detected');
        final storedValue =
            await _localStorageService.getData('is_free_trial_view');
        print("Stored value: $storedValue");
        isFreeTrial = storedValue ?? false;
        print('Free trial plan detected, is_free_trial_view: $isFreeTrial');
      }

      state = isFreeTrial;
    } catch (e) {
      print('Error in loadFreeTrialViewState: $e');
      state = true;
    }
  }

  Future<void> setFirstViewComplete() async {
    try {
      print("calling setFirstViewComplete");
      await _localStorageService.saveData('is_free_trial_view', true);
      print(
          "is_free_trial_view set to true ${await _localStorageService.getData('is_free_trial_view')}");
      state = true;
    } catch (e) {
      // Handle error if needed
    }
  }
}
