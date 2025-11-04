import 'package:em_signer_flutter/commons/domain/usecases/get_regions_data_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/api_config_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/centralized_datasource_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/data_repository_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/local_storage_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/o_auth_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/login_page/app/view_models/login_page_state.dart';
import 'package:em_signer_flutter/pages/login_page/data/datasources/login_datasource.dart';
import 'package:em_signer_flutter/pages/login_page/data/respositories/login_repository_impl.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/forgot_password_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/get_login_modes_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/login_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/login_with_mobile_otp_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/login_with_otp_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/sign_in_with_google_o_auth_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/sign_in_with_microsoft_o_auth_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/sign_in_with_subscriber_idp_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../view_models/login_view_model.dart';

final loginDataSourceProvider = Provider((ref) {
  final errorHandler = ref.watch(errorHandlerProvider);
  final dioClient = ref.watch(dioClientProvider);
  return LoginDatasource(dioClient, errorHandler);
});

final loginRepositoryProvider = Provider((ref) {
  return LoginRepositoryImpl(
    ref.watch(loginDataSourceProvider),
    ref.watch(oAuthRepositoryProvider),
    ref.watch(centralizedLocalStorageProvider),
    ref.watch(centralizedDatasourceProvider),
  );
});

final loginUsecaseProvider = Provider((ref) {
  return LoginUsecase(ref.watch(loginRepositoryProvider));
});




final getRegionsDataUsecaseProvider = Provider((ref) {
  final repository = ref.watch(centralizedDataRepositoryProvider);
  return GetRegionsDataUsecase(repository);
});

final getLoginModesDataUsecaseProvider = Provider((ref) {
  final repository = ref.watch(loginRepositoryProvider);
  return GetSelectedLoginModesUsecase(repository);
});

final signInWithGoogleOAuthUsecaseProvider = Provider((ref) {
  return SignInWithGoogleOAuthUsecase(
    ref.watch(loginRepositoryProvider),
  );
});

final signInWithMicrosoftOAuthUsecaseProvider = Provider((ref) {
  return SignInWithMicrosoftOAuthUsecase(
    ref.watch(loginRepositoryProvider),
  );
});
final loginWithSubscriberIDPUsecaseProvider = Provider((ref){
  return SignInWithSubscriberIDPUsecase(ref.watch(loginRepositoryProvider));

});
final forgotPasswordUsecaseProvider = Provider((ref) {
  return ForgotPasswordUsecase(
    ref.watch(loginRepositoryProvider),
  );
});

final loginWithOtpUsecaseProvider = Provider((ref) {
  return LoginWithOtpUsecase(
    ref.watch(loginRepositoryProvider),
  );
});
final loginWithMobileOtpUsecaseProvider = Provider((ref) {
  return LoginWithMobileOtpUsecase(
    ref.watch(loginRepositoryProvider),
  );
});

final loginPageProvider =
    StateNotifierProvider<LoginViewModel, LoginPageState>((ref) {
  // ref.listen(providerStateProvider, (_, __) {});

  final loginUsecase = ref.watch(loginUsecaseProvider);
  final getRegionsDataUsecase = ref.watch(getRegionsDataUsecaseProvider);
  final loginModes = ref.watch(getLoginModesDataUsecaseProvider);

  final signInWithGoogleOAuthUsecase =
      ref.watch(signInWithGoogleOAuthUsecaseProvider);
  final signInWithMicrosoftOAuthUsecase =
      ref.watch(signInWithMicrosoftOAuthUsecaseProvider);

  final notificationService = ref.watch(notificationServiceProvider);
  final forgotPasswordUsecase = ref.watch(forgotPasswordUsecaseProvider);
  
  return LoginViewModel(
    getRegionsDataUsecase,
    loginUsecase,
    loginModes,
    signInWithGoogleOAuthUsecase,
    signInWithMicrosoftOAuthUsecase,
    notificationService,
    forgotPasswordUsecase,
    ref.read(loginWithSubscriberIDPUsecaseProvider),
    ref.read(loginWithOtpUsecaseProvider),
    ref.read(loginWithMobileOtpUsecaseProvider),
    ref.read(localStorageServiceProvider),
  );
})
      ..registerProvider();
