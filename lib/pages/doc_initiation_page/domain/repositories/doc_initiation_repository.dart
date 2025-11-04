import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

abstract class DocInitiationRepository {
  Future<List<ParticipantEntity>> getAllSignersForSign();

  Future<bool> addExternalParticipant(ParticipantEntity participant);
}
