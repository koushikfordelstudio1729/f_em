import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';

class WelcomePageState {
  final List<LanguageEntity> languages;
  final LanguageEntity? selectedLanguage;
  final bool isLanguageSelectionOpened;
  final bool isLoading;

  WelcomePageState({
    this.languages = const [],
    this.selectedLanguage,
    // When the language selection needs to be invoked the below parameter should be false
    this.isLanguageSelectionOpened = true,
    this.isLoading = false,
  });

  WelcomePageState copyWith({
    List<LanguageEntity>? languages,
    LanguageEntity? selectedLanguage,
    bool? isLanguageSelectionOpened,
    bool? isLoading,
  }) {
    return WelcomePageState(
      languages: languages ?? this.languages,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      isLanguageSelectionOpened:
          isLanguageSelectionOpened ?? this.isLanguageSelectionOpened,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
