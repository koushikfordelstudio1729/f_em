import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class TextboxPlaceholderEntity {
  final bool isMandetory;
  final String id;
  final ParticipantEntity assignee;
  final bool isBold;
  final bool isItalic;
  final AlignmentType alignment;
  final String font;
  final int? boxCount;
  final String placeholder;
  final int maxLength;
  final String toolTip;
  final String validation;
  final String caption;
  final bool isMultiline;
  final bool isQrEnabled;

  TextboxPlaceholderEntity({
    required this.id,
    required this.assignee,
    required this.isBold,
    required this.isItalic,
    required this.alignment,
    required this.font,
    required this.caption,
    required this.isQrEnabled,
    this.boxCount,
    this.isMandetory = false,
    this.placeholder = '',
    this.maxLength = 255,
    this.toolTip = '',
    this.validation = '',
    this.isMultiline = false,
  });
}
