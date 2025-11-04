import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/language_provider.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/view_models/welcome_page_state.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/usecases/get_languages_usecase.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/usecases/get_selected_language_usecase.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/usecases/select_language_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WelcomePageViewmodel extends StateNotifier<WelcomePageState> {
  final GetLanguagesUsecase _getLanguagesUsecase;
  final SelectLanguageUsecase _selectLanguageUsecase;
  final GetSelectedLanguageUsecase _getSelectedLanguageUsecase;
  final Ref ref;

  WelcomePageViewmodel(
    this._getLanguagesUsecase,
    this._getSelectedLanguageUsecase,
    this._selectLanguageUsecase,
    this.ref,
  ) : super(WelcomePageState(isLoading: true)) {
    _initialize();
  }

  Future<void> _initialize() async {
    final List<LanguageEntity> languages = await _getLanguagesUsecase.call();
    final LanguageEntity? selectedLanguage =
        await _getSelectedLanguageUsecase.call();

    state = state.copyWith(
      languages: languages,
      selectedLanguage: selectedLanguage,
      isLoading: false,
    );
  }

  onNext() {
    state = state.copyWith(isLoading: true);
    state = state.copyWith(isLanguageSelectionOpened: false);
    _selectLanguageUsecase(state.selectedLanguage!);
    ref
        .read(languageProvider.notifier)
        .selectLanguage(language: state.selectedLanguage!);
  }

  onLanguageSelected(LanguageEntity language) {
    state = state.copyWith(selectedLanguage: language);
  }

  updateLanguageSelectionOpened(bool isOpened) {
    state = state.copyWith(isLanguageSelectionOpened: isOpened);
  }
}
