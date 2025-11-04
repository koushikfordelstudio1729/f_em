import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/dsc_menu_and_applications/app/viewmodels/dsc_menu_and_applications_state.dart';
import 'package:em_signer_flutter/pages/dsc_menu_and_applications/app/viewmodels/dsc_menu_and_applications_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dscMenuAndApplicationsProvider = StateNotifierProvider<
    DscMenuAndApplicationsViewmodel, DscMenuAndApplicationsState>(
  (ref) {
    return DscMenuAndApplicationsViewmodel();
  },
)..registerProvider();
