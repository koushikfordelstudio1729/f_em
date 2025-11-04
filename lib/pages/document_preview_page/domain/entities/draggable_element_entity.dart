import 'dart:ui';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class DraggableElementEntity {
  // Base properties for all draggable elements
  final String id;
  final String label;
  final int pageIndex;
  final Offset position;
  final Size size;
  final ParticipantEntity? participant;
  final PlaceholderType type;
  final bool isFieldTypeChange;
  final int mergedPages;

  // Text formatting properties
  final bool? isBold;
  final bool? isItalic;
  final AlignmentType? alignment;
  final String? font;
  final int? fontSize;
  final String? fontColor;
  final String? caption;
  final bool? isQrEnabled;

  // Checkbox and Radio properties
  final bool? isMultiline;
  final String? groupName;
  final String? placeholder;
  final String? tagName;
  final bool? isChecked; // New field for checkboxes
  final List<String>? options; // New field for radio button options
  final int? selectedOptionIndex; // New field for selected radio option

  // Signature properties
  final List<String>? authenticationType; // Changed to a list of strings
  final List<String>? additionalVerification; // Changed to a list of strings
  final bool? isInvisible;
  final List<String>? signatureTypes;

  // Data and positioning properties
  final String? data; // Replaces base64Data, more generic data field
  final int? selectedPage;

  // Textbox specific properties
  final bool? isMandetory;
  final int? boxCount;
  final int? maxLength;
  final String? toolTip;
  final String? validation;

  // QR Code specific properties
  final bool? isHybridQr;

  final int? documentId;
  final String? dataControlId;
  final int? documentIndex;

  DraggableElementEntity({
    required this.id,
    required this.label,
    required this.pageIndex,
    required this.position,
    required this.size,
    required this.participant,
    required this.type,
    this.isFieldTypeChange = false,
    // Optional properties
    this.isBold,
    this.isItalic,
    this.alignment,
    this.font,
    this.fontSize,
    this.fontColor,
    this.caption,
    this.isQrEnabled,
    this.isMultiline,
    this.groupName,
    this.placeholder,
    this.tagName,
    this.authenticationType,
    this.additionalVerification,
    this.isInvisible,
    this.data,
    this.selectedPage,
    this.isMandetory,
    this.boxCount,
    this.maxLength,
    this.toolTip,
    this.validation,
    this.isHybridQr,
    this.isChecked,
    this.options,
    this.selectedOptionIndex,
    this.documentId,
    this.dataControlId,
    this.mergedPages  =0,
     this.documentIndex,
     this.signatureTypes,
  });

  DraggableElementEntity copyWith({
    String? id,
    String? label,
    int? pageIndex,
    Offset? position,
    Size? size,
    ParticipantEntity? participant,
    PlaceholderType? type,
    bool? isFieldTypeChange,
    bool? isBold,
    bool? isItalic,
    AlignmentType? alignment,
    String? font,
    int? fontSize,
    String? fontColor,
    String? caption,
    bool? isQrEnabled,
    bool? isMultiline,
    String? groupName,
    String? placeholder,
    String? tagName,
    List<String>? authenticationType,
    List<String>? additionalVerification,
    List<String>? signatureTypes,
    bool? isInvisible,
    String? data,
    int? selectedPage,
    bool? isMandetory,
    int? boxCount,
    int? maxLength,
    String? toolTip,
    String? validation,
    bool? isHybridQr,
    bool? isChecked,
    List<String>? options,
    int? selectedOptionIndex,
    int? documentId,
    String? dataControlId,
    int? documentIndex,
    int? mergedPages,
  }) {
    return DraggableElementEntity(
      id: id ?? this.id,
      label: label ?? this.label,
      pageIndex: pageIndex ?? this.pageIndex,
      position: position ?? this.position,
      size: size ?? this.size,
      participant: participant ?? this.participant,
      type: type ?? this.type,
      isFieldTypeChange: isFieldTypeChange ?? this.isFieldTypeChange,
      isBold: isBold ?? this.isBold,
      isItalic: isItalic ?? this.isItalic,
      alignment: alignment ?? this.alignment,
      font: font ?? this.font,
      fontSize: fontSize ?? this.fontSize,
      fontColor: fontColor ?? this.fontColor,
      caption: caption ?? this.caption,
      isQrEnabled: isQrEnabled ?? this.isQrEnabled,
      isMultiline: isMultiline ?? this.isMultiline,
      groupName: groupName ?? this.groupName,
      placeholder: placeholder ?? this.placeholder,
      tagName: tagName ?? this.tagName,
      authenticationType: authenticationType ?? this.authenticationType,
      additionalVerification:
          additionalVerification ?? this.additionalVerification,
      signatureTypes: signatureTypes ?? this.signatureTypes,
      isInvisible: isInvisible ?? this.isInvisible,
      data: data ?? this.data,
      selectedPage: selectedPage ?? this.selectedPage,
      isMandetory: isMandetory ?? this.isMandetory,
      boxCount: boxCount ?? this.boxCount,
      maxLength: maxLength ?? this.maxLength,
      toolTip: toolTip ?? this.toolTip,
      validation: validation ?? this.validation,
      isHybridQr: isHybridQr ?? this.isHybridQr,
      isChecked: isChecked ?? this.isChecked,
      options: options ?? this.options,
      selectedOptionIndex: selectedOptionIndex ?? this.selectedOptionIndex,
      documentId: documentId ?? this.documentId,
      dataControlId: dataControlId ?? this.dataControlId,
      documentIndex: documentIndex ?? this.documentIndex,
      mergedPages: mergedPages ?? this.mergedPages,
    );
  }

  @override
  String toString() {
    return 'DraggableElementEntity(id: $id, label: $label, type: $type, data: $data, documentId: $documentId, dataControlId: $dataControlId, documentIndex: $documentIndex, mergedPages: $mergedPages, pageIndex: $pageIndex, ...)';
  }
}
