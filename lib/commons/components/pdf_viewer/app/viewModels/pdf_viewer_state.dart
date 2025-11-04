import 'package:em_signer_flutter/commons/components/pdf_viewer/domain/entities/pdf_page_data.dart';
import 'package:flutter/material.dart';

class PdfViewerState {
  final List<PdfPageData> pdfPages;
  final Map<int, GlobalKey> pageKeys;
  final List<int> documentPageCounts;
  final int totalPages;
  final int currentDocumentIndex;
  final int relativePageIndex;
  final int currentPageIndex;
  final double scrollOffset;
  final bool isLoading;
  final bool isProgrammaticScroll;
  final double containerWidth;

  PdfViewerState({
    this.pdfPages = const [],
    this.pageKeys = const {},
    this.documentPageCounts = const [],
    this.totalPages = 0,
    this.currentDocumentIndex = 0,
    this.relativePageIndex = 0,
    this.currentPageIndex = 0,
    this.scrollOffset = 0,
    this.isLoading = true,
    this.isProgrammaticScroll = false,
    this.containerWidth = 0,
  });

  PdfViewerState copyWith({
    List<PdfPageData>? pdfPages,
    Map<int, GlobalKey>? pageKeys,
    List<int>? documentPageCounts,
    int? totalPages,
    int? currentDocumentIndex,
    int? relativePageIndex,
    int? currentPageIndex,
    double? scrollOffset,
    bool? isLoading,
    bool? isProgrammaticScroll,
    double? containerWidth,
  }) {
    return PdfViewerState(
      pdfPages: pdfPages ?? this.pdfPages,
      pageKeys: pageKeys ?? this.pageKeys,
      documentPageCounts: documentPageCounts ?? this.documentPageCounts,
      totalPages: totalPages ?? this.totalPages,
      currentDocumentIndex: currentDocumentIndex ?? this.currentDocumentIndex,
      relativePageIndex: relativePageIndex ?? this.relativePageIndex,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      scrollOffset: scrollOffset ?? this.scrollOffset,
      isLoading: isLoading ?? this.isLoading,
      isProgrammaticScroll: isProgrammaticScroll ?? this.isProgrammaticScroll,
      containerWidth: containerWidth ?? this.containerWidth,
    );
  }

  @override
  String toString() {
    return 'PdfViewerState(pdfPages: $pdfPages, pageKeys: $pageKeys, documentPageCounts: $documentPageCounts, totalPages: $totalPages, currentDocumentIndex: $currentDocumentIndex, relativePageIndex: $relativePageIndex, currentPageIndex: $currentPageIndex, scrollOffset: $scrollOffset, isLoading: $isLoading, isProgrammaticScroll: $isProgrammaticScroll)';
  }
}
