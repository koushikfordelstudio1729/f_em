import 'dart:math';

import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/constants/pdf_constants.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_widgets/placeholder_content_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DraggableSigningPlaceholderWidget extends ConsumerStatefulWidget {
  final DraggableElementEntity element;

  final TransformationController transformationController;
  final void Function(DraggableElementEntity, BuildContext, WidgetRef)? onClick;
  final bool isInteractionAllowed;

  final ValueNotifier<bool> scrollEnabled;
  final int totalPages;
  final bool signatureNeeded;
  final bool? isSelected;

  const DraggableSigningPlaceholderWidget({
    super.key,
    required this.element,
    required this.transformationController,
    required this.scrollEnabled,
    required this.totalPages,
    this.onClick,
    this.isInteractionAllowed = true,
    required this.signatureNeeded,
    this.isSelected,
  });

  @override
  ConsumerState<DraggableSigningPlaceholderWidget> createState() =>
      _DraggableSigningPlaceholderWidgetState();
}

class _DraggableSigningPlaceholderWidgetState
    extends ConsumerState<DraggableSigningPlaceholderWidget> {
  late Offset position;
  late Size boxSize;
  late UserEntity currentUser;
  bool isCurrentUser = false;

  // Get minimum size based on type
  Size get _getMinSize {
    switch (widget.element.type) {
      case PlaceholderType.signature:
        if (isCurrentUser && widget.signatureNeeded) {
          return const Size(54, 40);
        } else {
          return const Size(44, 40);
        }
      case PlaceholderType.qrCode:
      case PlaceholderType.photo:
      case PlaceholderType.stamp:
        return const Size(40, 40);
      case PlaceholderType.checkbox:
        return const Size(15, 15);
      case PlaceholderType.radio:
        return const Size(15, 15);
      case PlaceholderType.qrDisclaimer:
        return const Size(80, 12);
      default:
        return const Size(44, 12);
    }
  }

  // Get maximum size based on type
  Size get _getMaxSize {
    switch (widget.element.type) {
      case PlaceholderType.qrCode:
      case PlaceholderType.photo:
      case PlaceholderType.stamp:
        return const Size(200, 200);
      case PlaceholderType.checkbox:
        return const Size(30, 30);
      case PlaceholderType.radio:
        return const Size(30, 30);
      default:
        return const Size(300, 200);
    }
  }

  @override
  void initState() {
    super.initState();
    position = widget.element.position;

    currentUser = ref.read(authProvider).user!;
    isCurrentUser = currentUser.email == widget.element.participant!.email;
    boxSize = widget.element.size;

    widget.transformationController.addListener(_updateWidgetTransformation);
  }

  @override
  void didUpdateWidget(DraggableSigningPlaceholderWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.element.position != oldWidget.element.position) {
      position = widget.element.position;
    }
  }

  @override
  void dispose() {
    widget.transformationController.removeListener(_updateWidgetTransformation);
    super.dispose();
  }

  void _updateWidgetTransformation() {
    setState(() {});
  }

  void _handleResize(DragUpdateDetails details, double scale) {
    final minSize = _getMinSize;
    final maxSize = _getMaxSize;
    final screenWidth = MediaQuery.of(context).size.width;
    final translation = widget.transformationController.value.getTranslation();
    final pdfState = ref.read(pdfViewerProvider);

    // Calculate new dimensions
    double newWidth = (boxSize.width + details.delta.dx / scale)
        .clamp(minSize.width, maxSize.width);
    double newHeight = (boxSize.height + details.delta.dy / scale)
        .clamp(minSize.height, maxSize.height);

    // For square elements, maintain aspect ratio
    if ([PlaceholderType.qrCode, PlaceholderType.photo, PlaceholderType.stamp]
        .contains(widget.element.type)) {
      final size = max(newWidth, newHeight);
      newWidth = size;
      newHeight = size;
    }

    double maxX = screenWidth - PdfConstants.pageMargin * 5;

    double totalHeight = 0;

    // Calculate total height of all pages
    for (var page in pdfState.pdfPages) {
      final scaleFactor = pdfState.containerWidth / page.originalSize.width;
      final scaledHeight =
          (page.originalSize.height * scaleFactor) - PdfConstants.pageMargin;
      totalHeight += scaledHeight;
    }

    // Calculate screen space coordinates
    double screenSpaceX = (position.dx * scale) + translation.x;
    double screenSpaceY = (position.dy * scale) + translation.y;

    // Check if new size would push the element out of bounds
    bool exceedsRightBound = screenSpaceX + (newWidth * scale) > maxX;
    bool exceedsBottomBound = screenSpaceY + (newHeight * scale) >
        totalHeight - PdfConstants.pageMargin * 0.5;

    // Adjust size if necessary
    if (exceedsRightBound) {
      newWidth = ((maxX - screenSpaceX) / scale).floor().toDouble();
    }
    if (exceedsBottomBound) {
      newHeight =
          ((totalHeight - PdfConstants.pageMargin - screenSpaceY) / scale)
              .floor()
              .toDouble();
    }

    newWidth = newWidth.clamp(minSize.width, maxSize.width);
    newHeight = newHeight.clamp(minSize.height, maxSize.height);

    setState(() {
      boxSize = Size(newWidth, newHeight);
    });
  }

  void _handleResizeEnd() {
    // Delay provider update until after build
    Future(() {
      if (!mounted) return;
      ref.read(documentPreviewPageProvider.notifier).updateDraggableElement(
            draggableElement: widget.element,
            newSize: boxSize,
          );
    });
  }

  Widget _buildSignatureBox(
    WidgetRef ref,
    bool isSelected,
    PlaceholderType type,
  ) {
    final scale = widget.transformationController.value.getMaxScaleOnAxis();
    final userSignatures = ref.watch(userSignatureProvider).base64Signatures;
    final userSignatureVersion = ref.watch(userSignatureProvider).version;
    final v2OrV3Enabled = ref.watch(userSignatureProvider).v2OrV3Enabled;
    final hasSignature = v2OrV3Enabled || userSignatures.isNotEmpty;
    final base64Signature =
        hasSignature && userSignatures.isNotEmpty ? userSignatures.last : null;

    final scaledWidth = boxSize.width;
    final scaledHeight = boxSize.height;
    final minSize = _getMinSize;

    Color getBackgroundColor() {
      if (type == PlaceholderType.qrCode ||
          type == PlaceholderType.qrDisclaimer) {
        return AppColors.brandNeutral200;
      }
      return widget.element.participant!.backgroundColor;
    }

    Color getBorderColor() {
      if (type == PlaceholderType.qrCode ||
          type == PlaceholderType.qrDisclaimer) {
        return AppColors.brandNeutral400;
      }
      return widget.element.participant!.borderColor;
    }

    return Container(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              if (isSelected)
                Container(
                  width: scaledWidth,
                  height: scaledHeight,
                  constraints: BoxConstraints(
                    minWidth: minSize.width,
                    minHeight: minSize.height,
                  ),
                  decoration: BoxDecoration(
                    color: getBackgroundColor(),
                    border: Border.all(
                      color: getBorderColor(),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SizedBox(
                          height: constraints.maxHeight,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: PlaceholderContentWidget(
                                  type: type,
                                  hasSignature: hasSignature,
                                  userSignatureVersion: userSignatureVersion,
                                  base64Signature: base64Signature,
                                  scale: 1.0,
                                  scaledWidth: scaledWidth,
                                  scaledHeight: scaledHeight,
                                  participant: widget.element.participant,
                                  element: widget.element,
                                  signatureNeeded: widget.signatureNeeded,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                )
              else
                Container(
                  width: scaledWidth,
                  height: scaledHeight,
                  constraints: BoxConstraints(
                    minWidth: minSize.width,
                    minHeight: minSize.height,
                  ),
                  decoration: BoxDecoration(
                    color: getBackgroundColor(),
                    boxShadow: [
                      BoxShadow(
                        color: getBackgroundColor(),
                        offset: const Offset(0, 0),
                        blurRadius: 12,
                        spreadRadius: 0,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Container(
                    decoration: ShapeDecoration(
                      shape: DashedBorder(
                        color: getBorderColor().withOpacity(
                            widget.isSelected != null && widget.isSelected!
                                ? 1
                                : 0.4),
                        dashWidth: 4,
                        dashSpace: 4,
                        strokeWidth: 1,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Center(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SizedBox(
                            height: constraints.maxHeight,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: PlaceholderContentWidget(
                                    type: type,
                                    hasSignature: hasSignature,
                                    userSignatureVersion: userSignatureVersion,
                                    base64Signature: base64Signature,
                                    scale: 1.0,
                                    scaledWidth: scaledWidth,
                                    scaledHeight: scaledHeight,
                                    participant: widget.element.participant,
                                    element: widget.element,
                                    signatureNeeded: widget.signatureNeeded,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              if (isSelected &&
                  widget.isInteractionAllowed &&
                  widget.element.type != PlaceholderType.checkbox &&
                  widget.element.type != PlaceholderType.radio)
                Positioned(
                  right: -5,
                  bottom: -5,
                  child: GestureDetector(
                    onPanUpdate: (details) => _handleResize(details, scale),
                    onPanEnd: (_) => _handleResizeEnd(),
                    child: Container(
                      width: 24,
                      height: 24,
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Transform.rotate(
                        angle: 1.5708,
                        child: SvgPicture.asset(
                          AppIcons.fullscreenIcon,
                          width: 16,
                          height: 16,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Offset _ensureWithinBounds(Offset currentPosition, double scale) {
    final screenWidth = MediaQuery.of(context).size.width;
    final translation = widget.transformationController.value.getTranslation();
    final pdfState = ref.read(pdfViewerProvider);

    double screenSpaceX = (currentPosition.dx * scale) + translation.x;
    double screenSpaceY = (currentPosition.dy * scale) + translation.y;

    // Calculate bounds
    double minX = PdfConstants.pageMargin.toDouble();
    double maxX =
        (screenWidth - (boxSize.width * scale) - PdfConstants.pageMargin * 5);

    double minY = PdfConstants.pageMargin.toDouble();

    // Calculate total height considering page margins and gaps
    double totalHeight = 0;
    int pageGap = PdfConstants.pageMargin; // Gap between pages

    for (var page in pdfState.pdfPages) {
      final scaleFactor = pdfState.containerWidth / page.originalSize.width;
      final scaledHeight = page.originalSize.height * scaleFactor;
      totalHeight += scaledHeight;

      print('Scale Factor: $scaleFactor');

      // Add gap after each page except the last one
      if (pdfState.pdfPages.indexOf(page) < pdfState.pdfPages.length - 1) {
        totalHeight += pageGap;
      }
    }

    // Calculate maxY considering:
    // 1. Total height of all pages including gaps
    // 2. Height of the draggable element
    // 3. Margins for safe placement
    double maxY = (totalHeight * scale) -
        (boxSize.height * scale) -
        (PdfConstants.pageMargin * pdfState.pdfPages.length * 1.65) -
        PdfConstants.pageMargin;

    // Debug prints
    print('Scale: $scale');
    print('Total height: $totalHeight');
    print('Scaled total height: ${totalHeight * scale}');
    print('Box height: ${boxSize.height}');
    print('Screen space Y: $screenSpaceY');
    print('MaxY: $maxY');
    print('Current Y: ${currentPosition.dy}');

    // Adjust position if out of bounds
    double newX = currentPosition.dx;
    double newY = currentPosition.dy;

    // Handle horizontal bounds
    if (screenSpaceX < minX) {
      newX = (minX - translation.x) / scale;
    } else if (screenSpaceX > maxX) {
      newX = (maxX - translation.x) / scale;
    }

    // Handle vertical bounds
    if (screenSpaceY < minY) {
      newY = (minY - translation.y) / scale;
    } else if (screenSpaceY > maxY) {
      newY = (maxY - translation.y) / scale;
    }

    return Offset(newX, newY);
  }

  @override
  Widget build(BuildContext context) {
    final scale = widget.transformationController.value.getMaxScaleOnAxis();
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);
    final isSelected = state.selectedElement?.id == widget.element.id;

    final transformedPosition = Offset(
      (position.dx),
      (position.dy),
    );

    print('dx = ${transformedPosition.dx}');
    print('dy = ${transformedPosition.dy}');

    return Positioned(
      left: transformedPosition.dx,
      top: transformedPosition.dy,
      child: RepaintBoundary(
        child: DraggableIdentifier(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (widget.onClick != null) {
                widget.onClick!(widget.element, context, ref);
              } else {
                if (isSelected) {
                  viewModel.deselectElement();
                } else {
                  viewModel.selectElement(widget.element.id);
                }
              }
            },
            onPanDown: (_) {
              if (widget.isInteractionAllowed) {
                widget.scrollEnabled.value = false;
              }
            },
            // onPanUpdate: widget.isInteractionAllowed ? _handleDrag : null,
            onPanEnd: widget.isInteractionAllowed
                ? (details) {
                    widget.scrollEnabled.value = true;

                    final boundedPosition =
                        _ensureWithinBounds(position, scale);

                    if (boundedPosition != position) {
                      setState(() {
                        position = boundedPosition;
                      });
                    }
                    viewModel.updateDraggableElement(
                      draggableElement: widget.element,
                      newPosition: position,
                    );
                  }
                : null,

            onPanUpdate: widget.isInteractionAllowed
                ? (details) {
                    final newPosition = Offset(
                      position.dx + details.delta.dx / scale,
                      position.dy + details.delta.dy / scale,
                    );
                    // Check bounds before updating position
                    final boundedPosition =
                        _ensureWithinBounds(newPosition, scale);
                    setState(() {
                      position = boundedPosition;
                    });
                  }
                : null,

            onPanCancel: () {
              widget.scrollEnabled.value = true;
            },
            child: _buildSignatureBox(ref, isSelected, widget.element.type),
          ),
        ),
      ),
    );
  }
}

class DraggableIdentifier extends SingleChildRenderObjectWidget {
  const DraggableIdentifier({
    super.key,
    required Widget child,
  }) : super(child: child);

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderDraggableIdentifier();
  }
}

class RenderDraggableIdentifier extends RenderProxyBox {}
