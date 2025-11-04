import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class SignaturePlaceholderEntity {
  final String id;
  final ParticipantEntity assignee;
  final String authenticationType;
  final String additionalVerification;
  final bool isInvisible;
  final int positionLeft;
  final int positionTop;

  SignaturePlaceholderEntity({
    required this.id,
    required this.assignee,
    required this.authenticationType,
    required this.additionalVerification,
    required this.isInvisible,
    required this.positionLeft,
    required this.positionTop,
  });
}
