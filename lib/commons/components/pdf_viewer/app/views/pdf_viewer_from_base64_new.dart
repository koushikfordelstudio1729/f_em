import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/viewModels/pdf_viewer_state.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/domain/entities/pdf_page_data.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/pdf_constants.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draggable_signing_placeholder_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PdfViewerFromBase64New extends ConsumerStatefulWidget {
  final List<String> base64Strings;
  final List<Widget>? draggableWidgets;
  final ValueNotifier<bool> scrollEnabled;
  final VoidCallback? onBackgroundTap;
  final Function(
    double containerWidth,
    List<PdfPageData> pdfPages,
  )? onPageSizesAvailable;

  const PdfViewerFromBase64New({
    super.key,
    required this.base64Strings,
    this.draggableWidgets,
    required this.scrollEnabled,
    this.onBackgroundTap,
    this.onPageSizesAvailable,
  });

  @override
  PdfViewerFromBase64NewState createState() => PdfViewerFromBase64NewState();
}

class PdfViewerFromBase64NewState
    extends ConsumerState<PdfViewerFromBase64New> {
  final ScrollController _scrollController = ScrollController();
  double containerWidth = 0; // Width of the PDF container
  int? _previousDocumentIndex;
  int? _previousRelativePageIndex;
  List<String>? _cachedBase64Strings;

  @override
  void initState() {
    super.initState();
    print('🔄 Initializing PDF Viewer');
    _cachedBase64Strings = List.from(widget.base64Strings);

    // Use post-frame callback to modify provider state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAllPdfImages();
    });
    _scrollController.addListener(_onScroll);
    print('✅ PDF Viewer initialized');
  }

  @override
  void didUpdateWidget(PdfViewerFromBase64New oldWidget) {
    super.didUpdateWidget(oldWidget);

    print('🔄 Checking for widget updates');

    bool isSameAsCached = _cachedBase64Strings != null &&
        _cachedBase64Strings!.length == widget.base64Strings.length &&
        !_cachedBase64Strings!
            .asMap()
            .entries
            .any((entry) => entry.value != widget.base64Strings[entry.key]);

    if (isSameAsCached) {
      print('⏭️ Base64 strings unchanged from cached version, skipping reload');
      return;
    }

    bool base64StringsChanged =
        oldWidget.base64Strings.length != widget.base64Strings.length ||
            oldWidget.base64Strings
                .asMap()
                .entries
                .any((entry) => entry.value != widget.base64Strings[entry.key]);

    if (base64StringsChanged) {
      print('📄 Base64 strings changed, reloading PDF images');

      _cachedBase64Strings = List.from(widget.base64Strings);

      // Use post-frame callback to modify provider state
      WidgetsBinding.instance.addPostFrameCallback((_) {
        try {
          ref.read(pdfViewerProvider.notifier).reset();
          _loadAllPdfImages();
        } catch (e) {
          print('❌ Error during widget update: $e');
        }
      });
    }
  }

  Future<void> _loadAllPdfImages() async {
    try {
      print('🔄 Starting PDF images loading from widget');
      await ref
          .read(pdfViewerProvider.notifier)
          .loadPdfImages(widget.base64Strings, context);
      print('✅ PDF images loading completed');
    } catch (e) {
      print('❌ Error loading PDF images from widget: $e');
    }
  }

  void _onScroll() {
    if (!mounted) return;

    // Debounce scroll updates to prevent too frequent state changes
    Future.microtask(() {
      try {
        final state = ref.read(pdfViewerProvider);
        final notifier = ref.read(pdfViewerProvider.notifier);

        if (state.isProgrammaticScroll) {
          print(
              '⏭️ Skipping scroll handling - programmatic scroll in progress');
          return;
        }

        if (state.documentPageCounts.isEmpty || state.pdfPages.isEmpty) {
          print('⚠️ No pages available for scroll handling');
          return;
        }

        double scrollOffset = _scrollController.offset;
        print('📜 Current scroll offset: $scrollOffset');

        double accumulatedHeight = 0;
        int currentPageIndex = 0;

        // Find the current page based on scroll position
        for (int i = 0; i < state.pdfPages.length; i++) {
          final page = state.pdfPages[i];
          final scaleFactor = (containerWidth - (PdfConstants.pageMargin * 2)) /
              page.originalSize.width;
          final pageHeight = page.originalSize.height * scaleFactor +
              (PdfConstants.pageMargin * 2);

          if (scrollOffset < accumulatedHeight + (pageHeight / 2)) {
            currentPageIndex = i;
            print('📑 Found current page index: $i');
            break;
          }
          accumulatedHeight += pageHeight;

          if (i == state.pdfPages.length - 1) {
            currentPageIndex = i;
            print('📑 At last page: $i');
          }
        }

        notifier.updateScrollOffset(scrollOffset);

        // Find which document this page belongs to
        int accumulatedPages = 0;
        for (int documentIndex = 0;
            documentIndex < state.documentPageCounts.length;
            documentIndex++) {
          accumulatedPages += state.documentPageCounts[documentIndex];

          if (currentPageIndex < accumulatedPages) {
            print(
                '📄 Updating to document $documentIndex, page $currentPageIndex');
            notifier.updateCurrentDocument(documentIndex);
            notifier.updateCurrentPage(currentPageIndex);
            break;
          }
        }
      } catch (e, stackTrace) {
        print('❌ Error during scroll handling: $e');
        print('Stack trace: $stackTrace');
      }
    });
  }

  void _scrollToSelectedDocument(int documentIndex, {int? pageIndex}) {
    if (!mounted) return;

    print('🔄 Scrolling to document: $documentIndex, page: ${pageIndex ?? 0}');

    try {
      final state = ref.read(pdfViewerProvider);
      final notifier = ref.read(pdfViewerProvider.notifier);

      if (state.documentPageCounts.isEmpty || state.pdfPages.isEmpty) {
        print('⚠️ Cannot scroll - no pages available');
        return;
      }

      // Ensure the documentIndex is within bounds
      if (documentIndex < 0 ||
          documentIndex >= state.documentPageCounts.length) {
        print('❌ Invalid documentIndex: $documentIndex');
        return;
      }

      // Get total pages in the selected document
      int totalPagesInDocument = state.documentPageCounts[documentIndex];

      // Ensure the pageIndex is within bounds of the document
      if (pageIndex != null &&
          (pageIndex < 0 || pageIndex >= totalPagesInDocument)) {
        print('❌ Invalid page index: $pageIndex for document $documentIndex');
        return;
      }

      // Compute the **absolute** page index in the entire list (across all documents)
      int absolutePageIndex = 0;
      for (int i = 0; i < documentIndex; i++) {
        absolutePageIndex +=
            state.documentPageCounts[i]; // Sum pages of previous documents
      }
      absolutePageIndex += pageIndex ?? 0;

      print('📜 Absolute Page Index in all documents: $absolutePageIndex');

      // Compute the scroll position based on accumulated heights
      double targetOffset = 0;
      for (int i = 0; i < absolutePageIndex; i++) {
        final page = state.pdfPages[i];
        final scaleFactor = (containerWidth - (PdfConstants.pageMargin * 2)) /
            page.originalSize.width;
        final pageHeight = page.originalSize.height * scaleFactor +
            (PdfConstants.pageMargin * 2);
        targetOffset += pageHeight;
      }

      print('📏 Calculated target offset: $targetOffset');
      notifier.updateProgrammaticScroll(true);

      _scrollController
          .animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      )
          .then((_) {
        if (!mounted) return;

        Future.microtask(() {
          notifier.updateProgrammaticScroll(false);
          notifier.updateCurrentPage(absolutePageIndex);
          notifier.updateScrollOffset(_scrollController.offset);
          print('✅ Scroll to document completed');
        });
      });
    } catch (e) {
      print('❌ Error scrolling to document: $e');
      ref.read(pdfViewerProvider.notifier).updateProgrammaticScroll(false);
    }
  }

  Widget _buildPage(int index, PdfPageData pageData) {
    try {
      print('🔨 Building page $index');
      final availableWidth = containerWidth - (PdfConstants.pageMargin * 2);
      final scaleFactor = availableWidth / pageData.originalSize.width;
      final scaledWidth = pageData.originalSize.width * scaleFactor;
      final scaledHeight = pageData.originalSize.height * scaleFactor;

      // Generate a unique key based on index rather than using state.pageKeys
      final pageKey = ValueKey('pdf_page_$index');

      return Container(
        key: pageKey, // Use locally generated key
        margin: EdgeInsets.all(PdfConstants.pageMargin.toDouble()),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.brandNeutral300),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: SizedBox(
          width: scaledWidth,
          height: scaledHeight,
          child: Image(
            image: pageData.image.image,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
            isAntiAlias: true,
          ),
        ),
      );
    } catch (e) {
      print('❌ Error building page $index: $e');
      return const SizedBox(); // Return empty widget on error
    }
  }

  @override
  Widget build(BuildContext context) {
    final pdfState = ref.watch(pdfViewerProvider);

    ref.listen<PdfViewerState>(
      pdfViewerProvider,
      (previous, next) {
        if (previous?.pdfPages.isEmpty == true && next.pdfPages.isNotEmpty) {
          widget.onPageSizesAvailable?.call(
            next.containerWidth,
            next.pdfPages,
          );
        }
      },
    );

    if ((_previousDocumentIndex != pdfState.currentDocumentIndex &&
            _previousRelativePageIndex == pdfState.relativePageIndex) &&
        !pdfState.isProgrammaticScroll) {
      _previousDocumentIndex = pdfState.currentDocumentIndex;
      // Use post-frame callback to avoid build-time state modifications
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToSelectedDocument(pdfState.currentDocumentIndex);
      });
    }

    if ((_previousRelativePageIndex != pdfState.relativePageIndex) &&
        !pdfState.isProgrammaticScroll) {
      _previousDocumentIndex = pdfState.currentDocumentIndex;
      _previousRelativePageIndex = pdfState.relativePageIndex;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToSelectedDocument(pdfState.currentDocumentIndex,
            pageIndex: pdfState.relativePageIndex);
      });
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        containerWidth = constraints.maxWidth;

        // Update state containerWidth in post-frame callback if it has changed
        if (containerWidth != pdfState.containerWidth) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              ref
                  .read(pdfViewerProvider.notifier)
                  .updateContainerWidth(containerWidth);
            }
          });
        }

        return pdfState.isLoading
            ? SizedBox(
                height: MediaQuery.of(context).size.height * .5,
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.brandNeutral200,
                  ),
                ),
              )
            : Listener(
                behavior: HitTestBehavior.translucent,
                onPointerDown: (event) {
                  final RenderBox box = context.findRenderObject() as RenderBox;
                  final result = BoxHitTestResult();
                  box.hitTest(result, position: event.localPosition);

                  bool hitDraggable = result.path.any(
                      (entry) => entry.target is RenderDraggableIdentifier);
                  if (!hitDraggable) {
                    widget.onBackgroundTap?.call();
                  }
                },
                child: ValueListenableBuilder<bool>(
                  valueListenable: widget.scrollEnabled,
                  builder: (context, canScroll, child) {
                    return SingleChildScrollView(
                      controller: _scrollController,
                      physics: canScroll
                          ? const AlwaysScrollableScrollPhysics()
                          : const NeverScrollableScrollPhysics(),
                      child: Center(
                        child: Stack(
                          children: [
                            Column(
                              key: const ValueKey(
                                  'pdf_pages_column'), // Add a unique key for the Column
                              children: pdfState.pdfPages
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                int index = entry.key;
                                PdfPageData pageData = entry.value;
                                return _buildPage(index, pageData);
                              }).toList(),
                            ),
                            if (widget.draggableWidgets != null)
                              ...widget.draggableWidgets!
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                return KeyedSubtree(
                                  key: ValueKey('draggable_${entry.key}'),
                                  child: entry.value,
                                );
                              }).toList(),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
      },
    );
  }

  @override
  void dispose() {
    // ref.read(pdfViewerProvider.notifier).cancelLoading();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }
}
