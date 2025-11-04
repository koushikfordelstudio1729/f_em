import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class RadioPlaceholderEntity {
  final String id;
  final ParticipantEntity assignee;
  final String groupName;
  final String placeholder;
  final String caption;

  RadioPlaceholderEntity({
    required this.id,
    required this.assignee,
    required this.groupName,
    required this.placeholder,
    required this.caption,
  });
}
