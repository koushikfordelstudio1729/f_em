import 'package:em_signer_flutter/commons/domain/usecases/get_regions_data_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/data_repository_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/o_auth_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/sign_in_with_microsoft_o_auth_usecase.dart';
import 'package:em_signer_flutter/pages/signup_page/app/view_models/sign_up_page_state.dart';
import 'package:em_signer_flutter/pages/signup_page/app/view_models/signup_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/signup_page/data/datasources/create_account_datasource.dart';
import 'package:em_signer_flutter/pages/signup_page/data/repositories/create_account_repository_impl.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/usecases/create_account_usecase.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/usecases/disposable_email_usecase.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/usecases/sign_up_with_google_o_auth_usecase.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/usecases/sign_up_with_microsoft_o_auth_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../login_page/app/providers/login_page_provider.dart';
import '../../../login_page/data/datasources/login_datasource.dart';
import '../../../login_page/domain/usecases/sign_in_with_google_o_auth_usecase.dart';

final createAccountDatasourceProvider = Provider((ref) {
  final errorHandler = ref.read(errorHandlerProvider);
  final dioClient = ref.read(dioClientProvider);

  return CreateAccountDatasource(dioClient, errorHandler);
});

final getRegionsDataUsecaseProvider = Provider((ref) {
  final repository = ref.read(centralizedDataRepositoryProvider);
  return GetRegionsDataUsecase(repository);
});

final getDisposableUsecaseProvider = Provider((ref){
  final repository = ref.read(createAccountRepositoryProvider);
  return DisposableEmailUsecase(repository);
});

final createAccountRepositoryProvider = Provider((ref) {
  return CreateAccountRepositoryImpl(
    ref.read(createAccountDatasourceProvider),
    ref.read(oAuthRepositoryProvider),
  );
});

final createAccountUsecaseProvider = Provider((ref) {
  return CreateAccountUsecase(
    ref.read(createAccountRepositoryProvider),
  );
});

final signUpWithGoogleOAuthUsecaseProvider = Provider((ref) {
  return SignUpWithGoogleOAuthUsecase(
    ref.read(createAccountRepositoryProvider),
  );
});

final signUpWithMicrosoftOAuthUsecaseProvider = Provider((ref) {
  return SignUpWithMicrosoftOAuthUsecase(
    ref.read(createAccountRepositoryProvider),
  );
});
final loginDataSourceProvider = Provider((ref) {
  final errorHandler = ref.watch(errorHandlerProvider);
  final dioClient = ref.watch(dioClientProvider);
  return LoginDatasource(dioClient, errorHandler);
});

final signInWithGoogleOAuthUsecaseProvider = Provider((ref) {
  return SignInWithGoogleOAuthUsecase(
    ref.watch(loginRepositoryProvider),
  );
});

final SignInWithMicrosoftOAuthUsecaseProvider = Provider((ref){

  return SignInWithMicrosoftOAuthUsecase(
    ref.watch(loginRepositoryProvider),
  );

});


final signupPageProvider =
    StateNotifierProvider<SignupPageViewmodel, SignUpPageState>((ref) {
  // ref.listen(providerStateProvider, (_, __) {});
  final signInWithGoogleOAuthUsecase =
      ref.watch(signInWithGoogleOAuthUsecaseProvider);

  final signInWithMicrosoftOAuthUsecase = ref.watch(signInWithMicrosoftOAuthUsecaseProvider);

  final getRegionsDataUsecase = ref.read(getRegionsDataUsecaseProvider);
  final createAccountUsecase = ref.read(createAccountUsecaseProvider);
  final signUpWithGoogleOAuthUsecase =
      ref.read(signUpWithGoogleOAuthUsecaseProvider);
  final signUpWithMicrosoftOAuthUsecase =
      ref.read(signUpWithMicrosoftOAuthUsecaseProvider);
  final notificationService = ref.read(notificationServiceProvider);
  final disposableEmailUsecase = ref.read(getDisposableUsecaseProvider);

  return SignupPageViewmodel(
    getRegionsDataUsecase,
    createAccountUsecase,
    signUpWithGoogleOAuthUsecase,
    signUpWithMicrosoftOAuthUsecase,
    notificationService,
    disposableEmailUsecase,
    signInWithGoogleOAuthUsecase,
    signInWithMicrosoftOAuthUsecase
  );
})
      ..registerProvider();
