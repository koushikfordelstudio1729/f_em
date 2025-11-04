import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/commons/utils/services/language_service.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/view_models/welcome_page_state.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/view_models/welcome_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/welcome_page/data/repositories/welcome_page_repository_impl.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/usecases/get_languages_usecase.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/usecases/get_selected_language_usecase.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/usecases/select_language_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final languageServiceProvider =
    Provider((ref) => LanguageService(CentralizedLocalStorageService()));

// Repository provider
final welcomePageRepositoryProvider = Provider(
    (ref) => WelcomePageRepositoryImpl(ref.read(languageServiceProvider)));

// UseCase provider
final getLanguagesUsecaseProvider = Provider((ref) {
  final repository = ref.read(welcomePageRepositoryProvider);
  return GetLanguagesUsecase(repository);
});

final getSelectedLanguageUsecaseProvider = Provider((ref) {
  final repository = ref.read(welcomePageRepositoryProvider);
  return GetSelectedLanguageUsecase(repository);
});

final selectLanguageUsecaseProvider = Provider((ref) {
  final repository = ref.read(welcomePageRepositoryProvider);
  return SelectLanguageUsecase(repository);
});

// Language StateNotifier provider
final welcomePageProvider =
    StateNotifierProvider<WelcomePageViewmodel, WelcomePageState>((ref) {
  final getLanguagesUsecase = ref.read(getLanguagesUsecaseProvider);
  final getSelectedLanguageUsecase =
      ref.read(getSelectedLanguageUsecaseProvider);
  final selectLanguageUsecase = ref.read(selectLanguageUsecaseProvider);

  return WelcomePageViewmodel(
    getLanguagesUsecase,
    getSelectedLanguageUsecase,
    selectLanguageUsecase,
    ref,
  );
})
      ..registerProvider();
