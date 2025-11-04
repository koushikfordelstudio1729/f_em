import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';
import 'package:em_signer_flutter/commons/utils/services/language_service.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/repositories/welcome_page_repository.dart';

class WelcomePageRepositoryImpl implements WelcomePageRepository {
  final LanguageService _languageService;

  WelcomePageRepositoryImpl(this._languageService);

  @override
  Future<void> saveSelectedLanguage(LanguageEntity language) async {
    await _languageService.saveLanguage(language);
  }

  @override
  Future<List<LanguageEntity>> getLanguages() {
    return Future.value(AppConstants.supportedLanguages);
  }

  @override
  Future<LanguageEntity?> getSelectedLanguage() async {
    return await _languageService.loadLanguage();
  }
}
