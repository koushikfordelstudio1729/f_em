import 'package:em_signer_flutter/commons/presenters/providers/local_storage_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/isFirstView_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firstViewProvider = StateNotifierProvider<FirstViewViewModel, bool>(
  (ref) {
    final localStorageService = ref.read(localStorageServiceProvider);
    return FirstViewViewModel(localStorageService);
  },
)..registerProvider();