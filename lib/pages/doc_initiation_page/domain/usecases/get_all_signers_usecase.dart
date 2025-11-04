import 'package:em_signer_flutter/pages/doc_initiation_page/domain/repositories/doc_initiation_repository.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class GetAllSignersUsecase {
  final DocInitiationRepository _repository;

  GetAllSignersUsecase(this._repository);

  Future<List<ParticipantEntity>> call() async {
    return _repository.getAllSignersForSign();
  }
}
