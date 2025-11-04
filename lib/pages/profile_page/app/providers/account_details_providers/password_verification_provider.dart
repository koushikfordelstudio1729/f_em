import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/account_details_viewmodels/password_verification_viewmodel.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/password_verification_state.dart';
import 'package:em_signer_flutter/pages/profile_page/data/datasources/password_verification_datasource.dart';
import 'package:em_signer_flutter/pages/profile_page/data/repositories/password_verification_repository_impl.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/verify_password_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final passwordVerificationDatasourceProvider =
    Provider<PasswordVerificationDatasource>((ref) {
  return PasswordVerificationDatasource(
    ref.read(dioClientProvider),
    ref.read(errorHandlerProvider),
  );
});

final passwordVerificationRepositoryProvider =
    Provider<PasswordVerificationRepositoryImpl>((ref) {
  return PasswordVerificationRepositoryImpl(
      ref.read(passwordVerificationDatasourceProvider));
});

final verifyPasswordUseCaseProvider = Provider<VerifyPasswordUseCase>((ref) {
  return VerifyPasswordUseCase(
      ref.read(passwordVerificationRepositoryProvider));
});

final passwordVerificationProvider = StateNotifierProvider<
    PasswordVerificationViewModel, PasswordVerificationState>((ref) {
  return PasswordVerificationViewModel(
    ref.read(verifyPasswordUseCaseProvider),
    ref,
  );
});
