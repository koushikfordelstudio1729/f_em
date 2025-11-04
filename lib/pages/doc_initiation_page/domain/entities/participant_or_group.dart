import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participants_group_entity.dart';

class ParticipantOrGroup {
  final ParticipantOrGroupType type;
  final ParticipantEntity? participant;
  final ParticipantsGroupEntity? group;

  ParticipantOrGroup.participant(this.participant)
      : type = ParticipantOrGroupType.participant,
        group = null;

  ParticipantOrGroup.group(this.group)
      : type = ParticipantOrGroupType.group,
        participant = null;
}
