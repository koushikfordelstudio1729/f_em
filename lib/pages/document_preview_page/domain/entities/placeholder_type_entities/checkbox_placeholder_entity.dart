import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class CheckboxPlaceholderEntity {
  final String id;
  final bool isMultiline;
  final ParticipantEntity assignee;
  final String groupName;
  final String placeholder;
  final String tagName;
  final String caption;

  CheckboxPlaceholderEntity({
    required this.id,
    required this.assignee,
    required this.groupName,
    required this.placeholder,
    required this.tagName,
    required this.isMultiline,
    required this.caption,
  });
}
