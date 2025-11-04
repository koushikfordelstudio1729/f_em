import 'package:flutter/material.dart';

class PdfAnnotation {
  final String id;
  final String type;
  final Rect rect;
  final String? contents;
  final String? author;
  final String? modifiedDate;
  final int pageIndex;
  final Map<String, dynamic>? additionalData;

  PdfAnnotation({
    required this.id,
    required this.type,
    required this.rect,
    this.contents,
    this.author,
    this.modifiedDate,
    required this.pageIndex,
    this.additionalData,
  });

  /// Creates a copy of this annotation with the given fields replaced with new values
  PdfAnnotation copyWith({
    String? id,
    String? type,
    Rect? rect,
    String? contents,
    String? author,
    String? modifiedDate,
    int? pageIndex,
    Map<String, dynamic>? additionalData,
  }) {
    return PdfAnnotation(
      id: id ?? this.id,
      type: type ?? this.type,
      rect: rect ?? this.rect,
      contents: contents ?? this.contents,
      author: author ?? this.author,
      modifiedDate: modifiedDate ?? this.modifiedDate,
      pageIndex: pageIndex ?? this.pageIndex,
      additionalData: additionalData ?? this.additionalData,
    );
  }

  /// Converts annotation to a map representation
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'rect': {
        'left': rect.left,
        'top': rect.top,
        'right': rect.right,
        'bottom': rect.bottom,
      },
      'contents': contents,
      'author': author,
      'modifiedDate': modifiedDate,
      'pageIndex': pageIndex,
      'additionalData': additionalData,
    };
  }

  /// Creates an annotation from a map representation
  factory PdfAnnotation.fromMap(Map<String, dynamic> map) {
    final rectMap = map['rect'] as Map<String, dynamic>;

    return PdfAnnotation(
      id: map['id'] as String,
      type: map['type'] as String,
      rect: Rect.fromLTRB(
        (rectMap['left'] as num).toDouble(),
        (rectMap['top'] as num).toDouble(),
        (rectMap['right'] as num).toDouble(),
        (rectMap['bottom'] as num).toDouble(),
      ),
      contents: map['contents'] as String?,
      author: map['author'] as String?,
      modifiedDate: map['modifiedDate'] as String?,
      pageIndex: map['pageIndex'] as int,
      additionalData: map['additionalData'] as Map<String, dynamic>?,
    );
  }

  @override
  String toString() {
    return 'PdfAnnotation(id: $id, type: $type, rect: $rect, pageIndex: $pageIndex)';
  }
}
