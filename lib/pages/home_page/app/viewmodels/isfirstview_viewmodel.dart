import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';

class FirstViewViewModel extends StateNotifier<bool> {
  final CentralizedLocalStorageService _localStorageService;

  FirstViewViewModel(this._localStorageService) : super(true) {
    loadFirstViewState();
  }

  Future<void> loadFirstViewState() async {
    try {
      bool? isFirstView = await _localStorageService.getData('is_first_view');
      state = isFirstView ?? true;
    } catch (e) {
      state = true;
    }
  }

  Future<void> setFirstViewComplete() async {
    try {
      await _localStorageService.saveData('is_first_view', false);
      state = false;
    } catch (e) {
      // Handle error if needed
    }
  }
}