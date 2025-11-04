import 'package:em_signer_flutter/commons/presenters/providers/local_storage_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/home_page_state.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/account_details_viewmodels/account_details_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provide an AccountDetailsViewmodel that takes exactly two parameters:
///   1. HomePageState
///   2. CentralizedLocalStorageService
final accountDetailsProvider =
    StateNotifierProvider<AccountDetailsViewmodel, HomePageState>(
  (ref) {
    final homeState = ref.watch(homePageProvider);
    final localStorage = ref.watch(localStorageServiceProvider);
    // We no longer pass a third argument here!
    return AccountDetailsViewmodel(homeState, localStorage);
  },
);

final locationServiceEnabledProvider = StateProvider<bool>((ref) => false);
