import 'dart:ui';

import 'package:em_signer_flutter/commons/components/pdf_viewer/domain/entities/pdf_page_data.dart';
import 'package:em_signer_flutter/commons/constants/pdf_constants.dart';

class PageLocation {
  final int documentIndex;
  final int pageIndex;
  final double relativeYOffset;

  PageLocation(
      {required this.documentIndex,
      required this.pageIndex,
      required this.relativeYOffset});

  @override
  toString() {
    return 'PageLocation(documentIndex: $documentIndex, pageIndex: $pageIndex, relativeYOffset: $relativeYOffset)';
  }
}

/// Represents coordinates in the API format (bottom-left based)
class ApiCoordinates {
  final int top;
  final int left;
  final int width;
  final int height;
  final int documentIndex;
  final int pageIndex;

  const ApiCoordinates({
    required this.top,
    required this.left,
    required this.width,
    required this.height,
    this.documentIndex = 0,
    this.pageIndex = 0,
  });

  @override
  String toString() {
    return 'ApiCoordinates(top: $top, left: $left, width: $width, height: $height)';
  }
}

/// Represents coordinates in the UI format (top-left based)
class UiCoordinates {
  final Offset position;
  final Size size;

  const UiCoordinates({
    required this.position,
    required this.size,
  });

  @override
  String toString() {
    return 'UiCoordinates(position: $position, size: $size)';
  }
}

class PositionUtils {
  /// Converts UI coordinates (top-left based) to API coordinates (bottom-left based)
  ///
  /// @param uiCoordinates The UI coordinates
  /// @param pageHeight The total height of the page
  /// @returns ApiCoordinates containing the converted values
  static ApiCoordinates uiToApiCoordinates({
    required UiCoordinates uiCoordinates,
    required List<PdfPageData> pdfPages,
    required double containerWidth,
  }) {
    PageLocation location = getPageLocationFromYOffset(
        yOffset: uiCoordinates.position.dy,
        pdfPages: pdfPages,
        containerWidth: containerWidth);

    // Find the matching page data
    var pageData = pdfPages.firstWhere((page) =>
        page.documentIndex == location.documentIndex &&
        page.pageIndex == location.pageIndex);

    final availableWidth = containerWidth - (PdfConstants.pageMargin * 2);
    final scaleFactor = pageData.originalSize.width / availableWidth;

    final left =
        (uiCoordinates.position.dx - PdfConstants.pageMargin) * scaleFactor;

    final currentScreenPageHeight = pageData.originalSize.height / scaleFactor;
    final height = ((currentScreenPageHeight + PdfConstants.pageMargin) -
            (location.relativeYOffset + uiCoordinates.size.height)) *
        scaleFactor;
    
    final top = height + uiCoordinates.size.height.round() * scaleFactor;
    
    final width = left + uiCoordinates.size.width * scaleFactor;

    return ApiCoordinates(
      top: top.round(),
      left: left.round(),
      width: width.round(),
      height: height.round(),
      documentIndex: location.documentIndex,
      pageIndex: location.pageIndex,
    );
  }

  /// Converts API coordinates (bottom-left based) to UI coordinates (top-left based)
  ///
  /// @param apiCoordinates The API coordinates
  /// @param pageHeight The total height of the page
  /// @returns UiCoordinates containing the converted values
  static const Size defaultPageSize = Size(595, 842); // A4 size in points

  static UiCoordinates apiToUiCoordinates({
    required ApiCoordinates apiCoordinates,
    required Size originalPageSize,
    required double containerWidth,
  }) {
    final availableWidth = containerWidth - (PdfConstants.pageMargin * 2);
    final scaleFactor = availableWidth / originalPageSize.width;

    // Convert left coordinate
    final dx = (apiCoordinates.left * scaleFactor) + PdfConstants.pageMargin;

    // Calculate height in UI space
    final uiHeight = (apiCoordinates.top - apiCoordinates.height) * scaleFactor;

    // Convert top coordinate from bottom-based to top-based
    final screenPageHeight = originalPageSize.height * scaleFactor;
    final dy = screenPageHeight +
        PdfConstants.pageMargin -
        (apiCoordinates.top * scaleFactor);

    // Calculate width and height for UI
    final uiWidth = (apiCoordinates.width - apiCoordinates.left) * scaleFactor;

    return UiCoordinates(
      position: Offset(dx, dy),
      size: Size(uiWidth, uiHeight),
    );
  }

  static UiCoordinates scaleToActualSize({
    required UiCoordinates coordinates,
    required Size originalPageSize,
    required Size actualPageSize,
    required double containerWidth,
  }) {
    // First convert to API coordinates using the default page size
    final apiCoords = () {
      final availableWidth = containerWidth + (PdfConstants.pageMargin * 2);
      final scaleFactor = originalPageSize.width / availableWidth;

      final left =
          (coordinates.position.dx - PdfConstants.pageMargin) * scaleFactor;

      final currentScreenPageHeight = originalPageSize.height / scaleFactor;
      final height = (((currentScreenPageHeight + PdfConstants.pageMargin) -
              (coordinates.position.dy + coordinates.size.height)) *
          scaleFactor);

      final top = height + coordinates.size.height.round() * scaleFactor;
      final width = left + coordinates.size.width * scaleFactor;

      return ApiCoordinates(
        top: top.round(),
        left: left.round(),
        width: width.round(),
        height: height.round(),
      );
    }();

    // Then convert back to UI coordinates using the actual page size
    return apiToUiCoordinates(
      apiCoordinates: apiCoords,
      originalPageSize: actualPageSize,
      containerWidth: containerWidth,
    );
  }

  static PageLocation getPageLocationFromYOffset({
    required double yOffset,
    required List<PdfPageData> pdfPages,
    required double containerWidth,
  }) {
    double currentTotalHeight = 0;
    double lastHeight = 0;

    for (var page in pdfPages) {
      double scaleFactor = containerWidth / page.originalSize.width;
      double scaledPageHeight = page.originalSize.height * scaleFactor;
      lastHeight = scaledPageHeight;

      if (currentTotalHeight + scaledPageHeight > yOffset) {
        double relativeYOffset = yOffset - currentTotalHeight;
        return PageLocation(
            documentIndex: page.documentIndex,
            pageIndex: page.pageIndex,
            relativeYOffset: relativeYOffset);
      }

      currentTotalHeight += scaledPageHeight;
    }

    // If offset is beyond all pages, return last page
    var lastPage = pdfPages.last;
    return PageLocation(
        documentIndex: lastPage.documentIndex,
        pageIndex: lastPage.pageIndex,
        relativeYOffset: lastHeight);
  }
}
