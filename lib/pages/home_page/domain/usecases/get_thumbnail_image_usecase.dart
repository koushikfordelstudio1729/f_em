import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

class GetThumbnailImageUsecase {
  final HomePageRepository _repository;

  GetThumbnailImageUsecase(this._repository);

  Future<String> call(int documentId) async {
    return _repository.getImage(documentId);
  }
}
