import 'package:em_signer_flutter/commons/components/add_signature/domain/repositories/add_signature_repository.dart';

class GetMySignatureUsecase {
  final AddSignatureRepository _addSignatureRepository;

  GetMySignatureUsecase(this._addSignatureRepository);

  Future<List<String>> call() async {
    return await _addSignatureRepository.getMySignature();
  }
}
