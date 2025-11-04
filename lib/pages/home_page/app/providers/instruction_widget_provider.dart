import 'package:em_signer_flutter/commons/presenters/providers/local_storage_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/instruction_widget_viewmodel.dart';


// Provider to manage the visibility of the InstructionWidget
final instructionWidgetProvider =
    StateNotifierProvider<InstructionWidgetViewModel, bool>(
  (ref) {
    // Get the CentralizedLocalStorageService from the provider
    final localStorageService = ref.read(localStorageServiceProvider);

    // Pass the localStorageService to InstructionWidgetViewModel
    return InstructionWidgetViewModel(localStorageService);
  },
)..registerProvider();
