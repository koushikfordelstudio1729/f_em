import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';

abstract class WelcomePageRepository {
  Future<List<LanguageEntity>> getLanguages();
  Future<void> saveSelectedLanguage(LanguageEntity language);
  Future<LanguageEntity?> getSelectedLanguage();
}
