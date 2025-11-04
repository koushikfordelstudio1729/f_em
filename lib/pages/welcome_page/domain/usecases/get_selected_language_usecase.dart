import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/repositories/welcome_page_repository.dart';

class GetSelectedLanguageUsecase {
  final WelcomePageRepository _welcomePageRepository;

  GetSelectedLanguageUsecase(this._welcomePageRepository);

  Future<LanguageEntity?> call() async {
    return await _welcomePageRepository.getSelectedLanguage();
  }
}
