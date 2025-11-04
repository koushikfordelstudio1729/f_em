import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

class GetYoutubeVideolinksUsecase {
  final HomePageRepository _repository;

  GetYoutubeVideolinksUsecase(this._repository);

  Future<List<KnowMoreEntity> > call() async {
    return _repository.getYouTubeVideoLinks();
  }
}
