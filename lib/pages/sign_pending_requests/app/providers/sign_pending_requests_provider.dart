import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/viewmodels/sign_pending_requests_state.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/viewmodels/sign_pending_requests_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final signPendingRequestsProvider = StateNotifierProvider<SignPendingRequestsViewModel, SignPendingRequestsState>(
  (ref) => SignPendingRequestsViewModel(
    ref.read(navigationServiceProvider),
  ),
)..registerProvider();
