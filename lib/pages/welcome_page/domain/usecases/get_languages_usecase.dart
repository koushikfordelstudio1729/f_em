import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/repositories/welcome_page_repository.dart';

class GetLanguagesUsecase {
  final WelcomePageRepository _welcomePageRepository;

  GetLanguagesUsecase(this._welcomePageRepository);

  Future<List<LanguageEntity>> call() async {
    return await _welcomePageRepository.getLanguages();
  }
}
