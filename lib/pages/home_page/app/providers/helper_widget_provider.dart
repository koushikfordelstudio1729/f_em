import 'package:em_signer_flutter/commons/presenters/providers/local_storage_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/helper_widget_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider to manage the visibility of the HelperWidget
final helperWidgetProvider = StateNotifierProvider<HelperWidgetViewModel, bool>(
  (ref) {
    // Get the CentralizedLocalStorageService from the provider
    final localStorageService = ref.read(localStorageServiceProvider);

    // Pass the localStorageService to HelperWidgetViewModel
    return HelperWidgetViewModel(localStorageService);
  },
)..registerProvider();
