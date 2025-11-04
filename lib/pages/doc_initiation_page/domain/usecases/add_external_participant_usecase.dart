import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/repositories/doc_initiation_repository.dart';

class AddExternalParticipantUsecase {
  final DocInitiationRepository repository;

  AddExternalParticipantUsecase(this.repository);

  Future<bool> call(ParticipantEntity participant) async {
    return repository.addExternalParticipant(participant);
  }
}

