import 'package:em_signer_flutter/pages/document_signing_page/data/models/users_for_delegate_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class GetUsersForDelegateUsecase {
  final DocumentSigningRepository _repository;

  GetUsersForDelegateUsecase(this._repository);

  Future<List<UsersForDelegateModel>> call() async {
    return await _repository.getUsersForDelegate();
  }
}
