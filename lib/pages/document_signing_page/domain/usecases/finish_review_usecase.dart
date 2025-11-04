import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_sign_dto.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_signature_response.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class FinishReviewUsecase {
  final DocumentSigningRepository _repository;

  FinishReviewUsecase(this._repository);

  Future<ESignatureResponse> call(ESignDto dto) async {
    return await _repository.finishReview(dto);
  }
}
