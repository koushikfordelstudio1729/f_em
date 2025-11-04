import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'setup_credentials_viewmodel.dart';
import 'setup_credentials_state.dart';

final aadharOtpSetupCredentialsProvider =
    StateNotifierProvider<SetupCredentialsViewModel, SetupCredentialsState>(
  (ref) => SetupCredentialsViewModel(ref.read(navigationServiceProvider), ref),
);
