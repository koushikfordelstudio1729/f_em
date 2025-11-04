import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/repositories/welcome_page_repository.dart';

class SelectLanguageUsecase {
  final WelcomePageRepository _welcomePageRepository;

  SelectLanguageUsecase(this._welcomePageRepository);

  Future<void> call(LanguageEntity language) async {
    await _welcomePageRepository.saveSelectedLanguage(language);
  }
}
