import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class IdentificationNumberPlaceholderEntity {
  final String id;
  final ParticipantEntity assignee;
  final bool isBold;
  final bool isItalic;
  final AlignmentType alignment;
  final String font;
  final String caption;
  final bool isQrEnabled;

  IdentificationNumberPlaceholderEntity({
    required this.id,
    required this.assignee,
    required this.isBold,
    required this.isItalic,
    required this.alignment,
    required this.font,
    required this.caption,
    required this.isQrEnabled,
  });
}
