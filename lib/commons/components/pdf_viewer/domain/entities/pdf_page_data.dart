import 'package:flutter/material.dart';

class PdfPageData {
  final Image image;
  final Size originalSize;
  final int documentIndex;
  final int pageIndex;

  PdfPageData({
    required this.image,
    required this.originalSize,
    required this.documentIndex,
    required this.pageIndex,
  });

  PdfPageData copyWith({
    Image? image,
    Size? originalSize,
    int? documentIndex,
    int? pageIndex,
  }) {
    return PdfPageData(
      image: image ?? this.image,
      originalSize: originalSize ?? this.originalSize,
      documentIndex: documentIndex ?? this.documentIndex,
      pageIndex: pageIndex ?? this.pageIndex,
    );
  }

  double get aspectRatio => originalSize.width / originalSize.height;

  @override
  String toString() {
    return 'PdfPageData(documentIndex: $documentIndex, pageIndex: $pageIndex, originalSize: $originalSize)';
  }
}
