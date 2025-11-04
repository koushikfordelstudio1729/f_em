import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InstructionWidgetViewModel extends StateNotifier<bool> {
  final CentralizedLocalStorageService _localStorageService;

  // Constructor that takes CentralizedLocalStorageService
  InstructionWidgetViewModel(this._localStorageService) : super(true) {
    loadVisibilityState();
  }

  // Load the visibility state from Hive using CentralizedLocalStorageService
  Future<void> loadVisibilityState() async {
    try {
      bool? isVisible =
          await _localStorageService.getData('instruction_widget_visible');
      state = isVisible ?? true; // Default to true if no data found
    } catch (e) {
      // Handle error (optional)
      state = true; // Default to true if an error occurs
    }
  }

  // Hide the InstructionWidget and save the state to Hive
  Future<void> hideInstructionWidget() async {
    try {
      await _localStorageService.saveData('instruction_widget_visible', true);
      state = false; // Set the state to false to hide the widget
    } catch (e) {
      // Handle error (optional)
    }
  }
}
