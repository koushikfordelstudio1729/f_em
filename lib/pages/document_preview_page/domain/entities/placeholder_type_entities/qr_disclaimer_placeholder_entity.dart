import 'package:em_signer_flutter/commons/constants/enums.dart';

class NamePlaceholderEntity {
  final String id;
  final bool isBold;
  final bool isItalic;
  final AlignmentType alignment;
  final String font;

  NamePlaceholderEntity({
    required this.id,
    required this.isBold,
    required this.isItalic,
    required this.alignment,
    required this.font,
  });
}
