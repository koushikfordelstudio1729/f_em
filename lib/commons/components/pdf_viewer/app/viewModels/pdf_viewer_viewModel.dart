import 'dart:async';

import 'package:em_signer_flutter/commons/components/pdf_viewer/app/viewModels/pdf_viewer_state.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/domain/entities/pdf_page_data.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PdfViewerNotifier extends StateNotifier<PdfViewerState>
    with ResettableNotifier<PdfViewerState> {
  PdfViewerNotifier() : super(PdfViewerState());
  final Utils utils = Utils();

  void updateContainerWidth(double width) {
    try {
      if (width <= 0) {
        print('⚠️ Warning: Attempted to set invalid container width: $width');
        return;
      }

      print('📏 Updating container width to: $width');

      // Only update if the width has actually changed
      if (state.containerWidth != width) {
        state = state.copyWith(containerWidth: width);
        print('✅ Container width updated successfully to: $width');
      }
    } catch (e) {
      print('❌ Error updating container width: $e');
    }
  }

  void updateCurrentDocument(int index) {
    try {
      print('📄 Updating current document index to: $index');
      print('Previous document index was: ${state.currentDocumentIndex}');

      state = state.copyWith(currentDocumentIndex: index);

      print('✅ Document index updated successfully');
      _printCurrentState();
    } catch (e, stackTrace) {
      print('❌ Error updating current document: $e');
      print('Stack trace: $stackTrace');
    }
  }

  void updateCurrentPage(int index) {
    try {
      print('📑 Updating current page index to: $index');
      print('Previous page index was: ${state.currentPageIndex}');

      state = state.copyWith(currentPageIndex: index);

      print('✅ Page index updated successfully');
      _printCurrentState();
    } catch (e, stackTrace) {
      print('❌ Error updating current page: $e');
      print('Stack trace: $stackTrace');
    }
  }

  void updateDocumentAndPageIndex(int docIndex, int relativePageIndex) {
    if (docIndex < 0 || docIndex >= state.documentPageCounts.length) {
      throw ArgumentError('Invalid document index');
    }
    if (relativePageIndex < 0 ||
        relativePageIndex >= state.documentPageCounts[docIndex]) {
      throw ArgumentError('Invalid relative page index');
    }

    int absolutePageIndex = 0;
    for (int i = 0; i < docIndex; i++) {
      absolutePageIndex += state.documentPageCounts[i];
    }
    absolutePageIndex += relativePageIndex;

    state = state.copyWith(
      currentDocumentIndex: docIndex,
      relativePageIndex: relativePageIndex,
      currentPageIndex: absolutePageIndex,
    );
  }

  void updateScrollOffset(double offset) {
    try {
      print('📜 Updating scroll offset to: $offset');
      state = state.copyWith(scrollOffset: offset);
      print('✅ Scroll offset updated successfully');
    } catch (e) {
      print('❌ Error updating scroll offset: $e');
    }
  }

  void updateProgrammaticScroll(bool value) {
    try {
      print('🔄 Setting programmatic scroll to: $value');
      state = state.copyWith(isProgrammaticScroll: value);
      print('✅ Programmatic scroll updated successfully');
    } catch (e) {
      print('❌ Error updating programmatic scroll: $e');
    }
  }

  Future<void> loadPdfImages(
      List<String> base64Strings, BuildContext context) async {
    try {
      print('🔄 Starting PDF images loading...');
      print('Number of documents to load: ${base64Strings.length}');

      state = state.copyWith(isLoading: true);

      List<PdfPageData> newPdfPages = [];
      Map<int, Size> newPageSizes = {};
      Map<int, GlobalKey> newPageKeys = {};
      List<int> newDocumentPageCounts = [];
      int totalPages = 0;
      int globalPageIndex = 0;

      for (int docIndex = 0; docIndex < base64Strings.length; docIndex++) {
        print('\n📄 Processing document $docIndex');

        try {
          // Use the enhanced converter that directly returns PdfPageData objects with original dimensions
          // and now includes annotations
          List<PdfPageData> pageDataList = await utils.convertPdfToImages(
              base64Strings[docIndex], context, docIndex);

          print(
              '✅ Successfully processed document $docIndex. Page count: ${pageDataList.length}');

          if (pageDataList.isEmpty) {
            print('⚠️ No pages processed for document $docIndex, skipping');
            continue;
          }

          newDocumentPageCounts.add(pageDataList.length);
          int documentPageIndex = 0;

          // Process each page data and update document indices
          for (var pageData in pageDataList) {
            print('\n🔍 Processing page:');
            print('  - Document Index: $docIndex');
            print('  - Document Page Index: $documentPageIndex');
            print('  - Global Page Index: $globalPageIndex');

            try {
              // Update the document and page indices, preserving annotations
              final updatedPageData = PdfPageData(
                image: pageData.image,
                originalSize: pageData.originalSize,
                documentIndex: docIndex,
                pageIndex: documentPageIndex,
              );

              print('📋 Updated PdfPageData:');
              print('  - Document Index: ${updatedPageData.documentIndex}');
              print('  - Page Index: ${updatedPageData.pageIndex}');
              print(
                  '  - Original Size: ${updatedPageData.originalSize.width}x${updatedPageData.originalSize.height}');

              newPdfPages.add(updatedPageData);
              newPageSizes[globalPageIndex] = updatedPageData.originalSize;
              newPageKeys[globalPageIndex] = GlobalKey();

              globalPageIndex++;
              documentPageIndex++;
            } catch (e) {
              print('❌ Error updating page metadata: $e');
              continue;
            }
          }

          totalPages += pageDataList.length;
          print(
              '📊 Document $docIndex completed. Pages in this document: ${pageDataList.length}');
        } catch (e, stackTrace) {
          print('❌ Error processing document $docIndex: $e');
          print(stackTrace.toString());
          continue;
        }
      }

      // Verify the processed data
      print('\n🔎 Verification of PdfPageData:');
      for (int i = 0; i < newPdfPages.length; i++) {
        print('Page $i:');
        print('  - Document Index: ${newPdfPages[i].documentIndex}');
        print('  - Page Index: ${newPdfPages[i].pageIndex}');
        print(
            '  - Original Size: ${newPdfPages[i].originalSize.width}x${newPdfPages[i].originalSize.height}');

        // Log annotation details if present
      }

      // Update state with processed data
      state = state.copyWith(
        pdfPages: newPdfPages,
        pageKeys: newPageKeys,
        documentPageCounts: newDocumentPageCounts,
        totalPages: totalPages,
        isLoading: false,
      );

      print('\n✅ PDF loading completed');
      _printCurrentState();
    } catch (e, stackTrace) {
      print('❌ Critical error in loadPdfImages: $e');
      print('Stack trace: $stackTrace');
      state = state.copyWith(isLoading: false);
    }
  }

  void _printCurrentState() {
    print('\n📊 Current State Summary:');
    print('Total Pages: ${state.totalPages}');
    print('Current Document Index: ${state.currentDocumentIndex}');
    print('Current Page Index: ${state.currentPageIndex}');
    print('Document Page Counts: ${state.documentPageCounts}');
    print('Is Loading: ${state.isLoading}');
    print('Is Programmatic Scroll: ${state.isProgrammaticScroll}');
    print('Number of PDF Pages: ${state.pdfPages.length}');
    print('Number of Page Keys: ${state.pageKeys.length}\n');

    // Print annotations summary
  }

  @override
  void reset() {
    print('🔄 Resetting PDF viewer state');
    state = PdfViewerState();
    print('✅ State reset completed');
    _printCurrentState();
  }
}
