import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';

class HelperWidgetViewModel extends StateNotifier<bool> {
  final CentralizedLocalStorageService _localStorageService;

  HelperWidgetViewModel(this._localStorageService) : super(true) {
    loadVisibilityState();
  }

  Future<void> loadVisibilityState() async {
    try {
      bool? isVisible =
          await _localStorageService.getData('helper_widget_visible');
      state = isVisible ?? true;
    } catch (e) {
      state = true;
    }
  }

  Future<void> hideHelperWidget() async {
    try {
      await _localStorageService.saveData('helper_widget_visible', false);
      state = false;
    } catch (e) {
      // Handle error if needed
    }
  }
}
