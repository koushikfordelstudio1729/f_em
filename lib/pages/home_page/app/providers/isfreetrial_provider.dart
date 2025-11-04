import 'package:em_signer_flutter/commons/presenters/providers/data_repository_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/local_storage_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/isFreeTrial_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final freeTrialProvider = StateNotifierProvider<FreeTrialViewModel, bool?>(
  (ref) {
    final localStorageService = ref.read(localStorageServiceProvider);
    final centralizedDataRepositoryImpl =
        ref.read(centralizedDataRepositoryProvider);
    return FreeTrialViewModel(
        centralizedDataRepositoryImpl, localStorageService);
  },
)..registerProvider();
