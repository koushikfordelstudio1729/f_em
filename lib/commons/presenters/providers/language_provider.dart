import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/commons/utils/services/language_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// global language viewmodel
class LanguageViewModel extends StateNotifier<LanguageEntity?> {
  final LanguageService _languageService;

  LanguageViewModel(this._languageService) : super(null) {
    loadSavedLanguage();
  }

  loadSavedLanguage() async {
    state = await _languageService.loadLanguage();
  }

  selectLanguage({
    required LanguageEntity language,
  }) {
    state = language;
  }
}

/// Riverpod provider for LocaleNotifier.
final languageProvider =
    StateNotifierProvider<LanguageViewModel, LanguageEntity?>((ref) {
  return LanguageViewModel(LanguageService(CentralizedLocalStorageService()));
})
      ..registerProvider();
