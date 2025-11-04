import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/add_signature_entity.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DrawSignatureWidget extends ConsumerStatefulWidget {
  const DrawSignatureWidget({super.key});

  @override
  ConsumerState<DrawSignatureWidget> createState() =>
      DrawSignatureWidgetState();
}

class DrawSignatureWidgetState extends ConsumerState<DrawSignatureWidget> {
  List<Offset> currentLine = [];
  final GlobalKey _gridKey = GlobalKey();
  Rect? _gridBounds;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final signatureState = ref.read(signatureProvider);
      final defaultName = signatureState.isInitials ? 'Initials' : 'Signature';
      ref.read(signatureProvider.notifier).startDrawSignature(defaultName);
      _updateGridBounds();
    });
  }

  void _updateGridBounds() {
    final RenderBox? renderBox =
        _gridKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final position = renderBox.localToGlobal(Offset.zero);
      _gridBounds = position & renderBox.size;
    }
  }

  bool _isPointWithinBounds(Offset point, BuildContext context) {
    final RenderBox? renderBox =
        _gridKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return false;

    final localPosition = renderBox.globalToLocal(point);
    return localPosition.dx >= 0 &&
        localPosition.dx <= renderBox.size.width &&
        localPosition.dy >= 0 &&
        localPosition.dy <= renderBox.size.height;
  }

  String get _clearButtonText {
    final isInitials = ref.read(signatureProvider).isInitials;
    return isInitials ? 'Clear Initials' : 'Clear';
  }

  double get _lineHeight {
    final isInitials = ref.read(signatureProvider).isInitials;
    return isInitials ? 0.5 : 1.0;
  }

  double get _strokeWidth {
    final isInitials = ref.read(signatureProvider).isInitials;
    return isInitials ? 1.5 : 2.0;
  }

  @override
  Widget build(BuildContext context) {
    final signatureState = ref.watch(signatureProvider);
    final activeSignature = signatureState.activeSignature;
    final hasSignature = activeSignature?.points.isNotEmpty ?? false;
    final isDrawingMode = activeSignature?.type == eSignatureType.drawn;

    if (!isDrawingMode) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(left: 10.0, right: 10.0),
      child: Column(
        children: [
          Expanded(
            child: Container(
              key: _gridKey,
              decoration: const BoxDecoration(
                color: AppColors.brandNeutral50,
              ),
              child: ClipRect(
                child: Stack(
                  children: [
                    CustomPaint(
                      painter: GridPainter(),
                      size: const Size(double.infinity, double.infinity),
                    ),
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 12,
                      child: Container(
                        height: _lineHeight,
                        color: AppColors.brandNeutral500,
                      ),
                    ),
                    GestureDetector(
                      onPanStart: (details) {
                        if (_isPointWithinBounds(
                            details.globalPosition, context)) {
                          final RenderBox renderBox = _gridKey.currentContext
                              ?.findRenderObject() as RenderBox;
                          final localPosition =
                              renderBox.globalToLocal(details.globalPosition);
                          setState(() => currentLine = [localPosition]);
                        }
                      },
                      onPanUpdate: (details) {
                        if (_isPointWithinBounds(
                                details.globalPosition, context) &&
                            currentLine.isNotEmpty) {
                          final RenderBox renderBox = _gridKey.currentContext
                              ?.findRenderObject() as RenderBox;
                          final localPosition =
                              renderBox.globalToLocal(details.globalPosition);
                          setState(() => currentLine.add(localPosition));
                        }
                      },
                      onPanEnd: (_) {
                        if (currentLine.isNotEmpty) {
                          ref
                              .read(signatureProvider.notifier)
                              .addSignatureStroke(List.from(currentLine));
                          setState(() => currentLine = []);
                        }
                      },
                      child: CustomPaint(
                        painter: SignaturePainter(
                          lines: [...?activeSignature?.points, currentLine],
                          color: activeSignature?.color ?? Colors.black,
                          strokeWidth: _strokeWidth,
                        ),
                        size: const Size(double.infinity, double.infinity),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.only(top: 5, left: 5, bottom: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _buildColorButton(Colors.black),
                    const SizedBox(width: 16),
                    _buildColorButton(const Color.fromRGBO(0, 0, 139, 1)),
                    const SizedBox(width: 16),
                    _buildColorButton(const Color.fromRGBO(255, 0, 0, 1)),
                    const SizedBox(width: 16),
                    _buildColorButton(const Color.fromRGBO(35, 171, 35, 1)),
                  ],
                ),
                if (hasSignature) _buildClearButton(),
              ],
            ),
          ),
        ],
      ),
    );

    // return Padding(
    //   padding: const EdgeInsets.only(left: 10.0, right: 10.0),
    //   child: Column(
    //     children: [
    //       Expanded(
    //         child: Column(
    //           children: [
    //             Flexible(
    //               child: Container(
    //                 key: _gridKey,
    //                 decoration: const BoxDecoration(
    //                   color: AppColors.brandNeutral50,
    //                 ),
    //                 child: ClipRect(
    //                   child: Stack(
    //                     children: [
    //                       CustomPaint(
    //                         painter: GridPainter(),
    //                         size: const Size(double.infinity, double.infinity),
    //                       ),
    //                       Positioned(
    //                         left: 12,
    //                         right: 12,
    //                         bottom: 12,
    //                         child: Container(
    //                           height: _lineHeight,
    //                           color: AppColors.brandNeutral500,
    //                         ),
    //                       ),
    //                       GestureDetector(
    //                         onPanStart: (details) {
    //                           if (_isPointWithinBounds(
    //                               details.globalPosition, context)) {
    //                             final RenderBox renderBox =
    //                                 _gridKey.currentContext?.findRenderObject()
    //                                     as RenderBox;
    //                             final localPosition = renderBox
    //                                 .globalToLocal(details.globalPosition);
    //                             setState(() => currentLine = [localPosition]);
    //                           }
    //                         },
    //                         onPanUpdate: (details) {
    //                           if (_isPointWithinBounds(
    //                                   details.globalPosition, context) &&
    //                               currentLine.isNotEmpty) {
    //                             final RenderBox renderBox =
    //                                 _gridKey.currentContext?.findRenderObject()
    //                                     as RenderBox;
    //                             final localPosition = renderBox
    //                                 .globalToLocal(details.globalPosition);
    //                             setState(() => currentLine.add(localPosition));
    //                           }
    //                         },
    //                         onPanEnd: (_) {
    //                           if (currentLine.isNotEmpty) {
    //                             ref
    //                                 .read(signatureProvider.notifier)
    //                                 .addSignatureStroke(List.from(currentLine));
    //                             setState(() => currentLine = []);
    //                           }
    //                         },
    //                         child: CustomPaint(
    //                           painter: SignaturePainter(
    //                             lines: [
    //                               ...?activeSignature?.points,
    //                               currentLine
    //                             ],
    //                             color: activeSignature?.color ?? Colors.black,
    //                             strokeWidth: _strokeWidth,
    //                           ),
    //                           size:
    //                               const Size(double.infinity, double.infinity),
    //                         ),
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //               ),
    //             ),
    //             Container(
    //               color: Colors.white,
    //               padding: const EdgeInsets.only(top: 5, left: 5, bottom: 5),
    //               child: Row(
    //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                 children: [
    //                   Row(
    //                     children: [
    //                       _buildColorButton(Colors.black),
    //                       const SizedBox(width: 16),
    //                       _buildColorButton(const Color.fromRGBO(0, 0, 139, 1)),
    //                       const SizedBox(width: 16),
    //                       _buildColorButton(const Color.fromRGBO(255, 0, 0, 1)),
    //                       const SizedBox(width: 16),
    //                       _buildColorButton(
    //                           const Color.fromRGBO(35, 171, 35, 1)),
    //                     ],
    //                   ),
    //                   if (hasSignature) _buildClearButton(),
    //                 ],
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );

    // return Padding(
    //   padding: const EdgeInsets.all(12.0),
    //   child: Column(
    //     children: [
    //       Expanded(
    //         child: SingleChildScrollView(
    //           child: IntrinsicHeight(
    //             child: Column(
    //               children: [
    //                 SizedBox(
    //                   height: MediaQuery.of(context).size.height *
    //                       0.6, // Adjust height
    //                   child: Column(
    //                     children: [
    //                       Expanded(
    //                         child: Container(
    //                           key: _gridKey,
    //                           decoration: const BoxDecoration(
    //                             color: AppColors.brandNeutral50,
    //                           ),
    //                           child: ClipRect(
    //                             child: Stack(
    //                               children: [
    //                                 CustomPaint(
    //                                   painter: GridPainter(),
    //                                   size: const Size(
    //                                       double.infinity, double.infinity),
    //                                 ),
    //                                 Positioned(
    //                                   left: 12,
    //                                   right: 12,
    //                                   bottom: 12,
    //                                   child: Container(
    //                                     height: _lineHeight,
    //                                     color: AppColors.brandNeutral500,
    //                                   ),
    //                                 ),
    //                                 GestureDetector(
    //                                   onPanStart: (details) {
    //                                     if (_isPointWithinBounds(
    //                                         details.globalPosition, context)) {
    //                                       final RenderBox renderBox = _gridKey
    //                                           .currentContext
    //                                           ?.findRenderObject() as RenderBox;
    //                                       final localPosition =
    //                                           renderBox.globalToLocal(
    //                                               details.globalPosition);
    //                                       setState(() =>
    //                                           currentLine = [localPosition]);
    //                                     }
    //                                   },
    //                                   onPanUpdate: (details) {
    //                                     if (_isPointWithinBounds(
    //                                             details.globalPosition,
    //                                             context) &&
    //                                         currentLine.isNotEmpty) {
    //                                       final RenderBox renderBox = _gridKey
    //                                           .currentContext
    //                                           ?.findRenderObject() as RenderBox;
    //                                       final localPosition =
    //                                           renderBox.globalToLocal(
    //                                               details.globalPosition);
    //                                       setState(() =>
    //                                           currentLine.add(localPosition));
    //                                     }
    //                                   },
    //                                   onPanEnd: (_) {
    //                                     if (currentLine.isNotEmpty) {
    //                                       ref
    //                                           .read(signatureProvider.notifier)
    //                                           .addSignatureStroke(
    //                                               List.from(currentLine));
    //                                       setState(() => currentLine = []);
    //                                     }
    //                                   },
    //                                   child: CustomPaint(
    //                                     painter: SignaturePainter(
    //                                       lines: [
    //                                         ...?activeSignature?.points,
    //                                         currentLine
    //                                       ],
    //                                       color: activeSignature?.color ??
    //                                           Colors.black,
    //                                       strokeWidth: _strokeWidth,
    //                                     ),
    //                                     size: const Size(
    //                                         double.infinity, double.infinity),
    //                                   ),
    //                                 ),
    //                               ],
    //                             ),
    //                           ),
    //                         ),
    //                       ),
    //                       Container(
    //                         color: Colors.white,
    //                         padding: const EdgeInsets.symmetric(
    //                             horizontal: 12, vertical: 16),
    //                         child: Row(
    //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                           children: [
    //                             Row(
    //                               children: [
    //                                 _buildColorButton(Colors.black),
    //                                 const SizedBox(width: 16),
    //                                 _buildColorButton(
    //                                     const Color.fromRGBO(0, 0, 139, 1)),
    //                                 const SizedBox(width: 16),
    //                                 _buildColorButton(
    //                                     const Color.fromRGBO(255, 0, 0, 1)),
    //                                 const SizedBox(width: 16),
    //                                 _buildColorButton(
    //                                     const Color.fromRGBO(35, 171, 35, 1)),
    //                               ],
    //                             ),
    //                             if (hasSignature) _buildClearButton(),
    //                           ],
    //                         ),
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );

    // return Padding(
    //   padding: const EdgeInsets.all(12.0),
    //   child: SingleChildScrollView(
    //     child: Column(
    //       mainAxisSize: MainAxisSize.min,
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         SizedBox(
    //           height: MediaQuery.of(context).size.height *
    //               0.4, // Adjust height dynamically
    //           child: Column(
    //             children: [
    //               Expanded(
    //                 child: Container(
    //                   key: _gridKey,
    //                   decoration: const BoxDecoration(
    //                     color: AppColors.brandNeutral50,
    //                   ),
    //                   child: ClipRect(
    //                     child: Stack(
    //                       children: [
    //                         CustomPaint(
    //                           painter: GridPainter(),
    //                           size:
    //                               const Size(double.infinity, double.infinity),
    //                         ),
    //                         Positioned(
    //                           left: 12,
    //                           right: 12,
    //                           bottom: 12,
    //                           child: Container(
    //                             height: _lineHeight,
    //                             color: AppColors.brandNeutral500,
    //                           ),
    //                         ),
    //                         GestureDetector(
    //                           onPanStart: (details) {
    //                             if (_isPointWithinBounds(
    //                                 details.globalPosition, context)) {
    //                               final RenderBox renderBox = _gridKey
    //                                   .currentContext
    //                                   ?.findRenderObject() as RenderBox;
    //                               final localPosition = renderBox
    //                                   .globalToLocal(details.globalPosition);
    //                               setState(() => currentLine = [localPosition]);
    //                             }
    //                           },
    //                           onPanUpdate: (details) {
    //                             if (_isPointWithinBounds(
    //                                     details.globalPosition, context) &&
    //                                 currentLine.isNotEmpty) {
    //                               final RenderBox renderBox = _gridKey
    //                                   .currentContext
    //                                   ?.findRenderObject() as RenderBox;
    //                               final localPosition = renderBox
    //                                   .globalToLocal(details.globalPosition);
    //                               setState(
    //                                   () => currentLine.add(localPosition));
    //                             }
    //                           },
    //                           onPanEnd: (_) {
    //                             if (currentLine.isNotEmpty) {
    //                               ref
    //                                   .read(signatureProvider.notifier)
    //                                   .addSignatureStroke(
    //                                       List.from(currentLine));
    //                               setState(() => currentLine = []);
    //                             }
    //                           },
    //                           child: CustomPaint(
    //                             painter: SignaturePainter(
    //                               lines: [
    //                                 ...?activeSignature?.points,
    //                                 currentLine
    //                               ],
    //                               color: activeSignature?.color ?? Colors.black,
    //                               strokeWidth: _strokeWidth,
    //                             ),
    //                             size: const Size(
    //                                 double.infinity, double.infinity),
    //                           ),
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //               Container(
    //                 color: Colors.white,
    //                 padding: const EdgeInsets.symmetric(
    //                     horizontal: 12, vertical: 16),
    //                 child: Row(
    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                   children: [
    //                     Row(
    //                       children: [
    //                         _buildColorButton(Colors.black),
    //                         const SizedBox(width: 16),
    //                         _buildColorButton(
    //                             const Color.fromRGBO(0, 0, 139, 1)),
    //                         const SizedBox(width: 16),
    //                         _buildColorButton(
    //                             const Color.fromRGBO(255, 0, 0, 1)),
    //                         const SizedBox(width: 16),
    //                         _buildColorButton(
    //                             const Color.fromRGBO(35, 171, 35, 1)),
    //                       ],
    //                     ),
    //                     if (hasSignature) _buildClearButton(),
    //                   ],
    //                 ),
    //               ),
    //             ],
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );

    // return Container(
    //   padding: const EdgeInsets.only(top: 8),
    //   child: Column(
    //     children: [
    //       Expanded(
    //         child: Container(
    //           key: _gridKey,
    //           decoration: const BoxDecoration(
    //             color: AppColors.brandNeutral50,
    //           ),
    //           child: ClipRect(
    //             child: Stack(
    //               children: [
    //                 CustomPaint(
    //                   painter: GridPainter(),
    //                   size: const Size(double.infinity, double.infinity),
    //                 ),
    //                 Positioned(
    //                   left: 12,
    //                   right: 12,
    //                   bottom: 12,
    //                   child: Container(
    //                     height: _lineHeight,
    //                     color: AppColors.brandNeutral500,
    //                   ),
    //                 ),
    //                 GestureDetector(
    //                   onPanStart: (details) {
    //                     if (_isPointWithinBounds(
    //                         details.globalPosition, context)) {
    //                       final RenderBox renderBox = _gridKey.currentContext
    //                           ?.findRenderObject() as RenderBox;
    //                       final localPosition =
    //                           renderBox.globalToLocal(details.globalPosition);
    //                       setState(() => currentLine = [localPosition]);
    //                     }
    //                   },
    //                   onPanUpdate: (details) {
    //                     if (_isPointWithinBounds(
    //                             details.globalPosition, context) &&
    //                         currentLine.isNotEmpty) {
    //                       final RenderBox renderBox = _gridKey.currentContext
    //                           ?.findRenderObject() as RenderBox;
    //                       final localPosition =
    //                           renderBox.globalToLocal(details.globalPosition);
    //                       setState(() => currentLine.add(localPosition));
    //                     }
    //                   },
    //                   onPanEnd: (_) {
    //                     if (currentLine.isNotEmpty) {
    //                       ref
    //                           .read(signatureProvider.notifier)
    //                           .addSignatureStroke(List.from(currentLine));
    //                       setState(() => currentLine = []);
    //                     }
    //                   },
    //                   child: CustomPaint(
    //                     painter: SignaturePainter(
    //                       lines: [...?activeSignature?.points, currentLine],
    //                       color: activeSignature?.color ?? Colors.black,
    //                       strokeWidth: _strokeWidth,
    //                     ),
    //                     size: const Size(double.infinity, double.infinity),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ),
    //       ),
    //       Container(
    //         color: Colors.white,
    //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    //         child: Row(
    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //           children: [
    //             Row(
    //               children: [
    //                 _buildColorButton(Colors.black),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(0, 0, 139, 1)),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(255, 0, 0, 1)),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(35, 171, 35, 1)),
    //               ],
    //             ),
    //             if (hasSignature) _buildClearButton(),
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );

    // return Container(
    //   padding: const EdgeInsets.only(top: 8),
    //   child: Column(
    //     children: [
    //       Flexible(
    //         child: Container(
    //           key: _gridKey,
    //           decoration: const BoxDecoration(
    //             color: AppColors.brandNeutral50,
    //           ),
    //           child: ClipRect(
    //             child: Stack(
    //               children: [
    //                 CustomPaint(
    //                   painter: GridPainter(),
    //                   size: const Size(double.infinity, double.infinity),
    //                 ),
    //                 Positioned(
    //                   left: 12,
    //                   right: 12,
    //                   bottom: 12,
    //                   child: Container(
    //                     height: _lineHeight,
    //                     color: AppColors.brandNeutral500,
    //                   ),
    //                 ),
    //                 GestureDetector(
    //                   onPanStart: (details) {
    //                     if (_isPointWithinBounds(
    //                         details.globalPosition, context)) {
    //                       final RenderBox renderBox = _gridKey.currentContext
    //                           ?.findRenderObject() as RenderBox;
    //                       final localPosition =
    //                           renderBox.globalToLocal(details.globalPosition);
    //                       setState(() => currentLine = [localPosition]);
    //                     }
    //                   },
    //                   onPanUpdate: (details) {
    //                     if (_isPointWithinBounds(
    //                             details.globalPosition, context) &&
    //                         currentLine.isNotEmpty) {
    //                       final RenderBox renderBox = _gridKey.currentContext
    //                           ?.findRenderObject() as RenderBox;
    //                       final localPosition =
    //                           renderBox.globalToLocal(details.globalPosition);
    //                       setState(() => currentLine.add(localPosition));
    //                     }
    //                   },
    //                   onPanEnd: (_) {
    //                     if (currentLine.isNotEmpty) {
    //                       ref
    //                           .read(signatureProvider.notifier)
    //                           .addSignatureStroke(List.from(currentLine));
    //                       setState(() => currentLine = []);
    //                     }
    //                   },
    //                   child: CustomPaint(
    //                     painter: SignaturePainter(
    //                       lines: [...?activeSignature?.points, currentLine],
    //                       color: activeSignature?.color ?? Colors.black,
    //                       strokeWidth: _strokeWidth,
    //                     ),
    //                     size: const Size(double.infinity, double.infinity),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ),
    //       ),
    //       Container(
    //         color: Colors.white,
    //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    //         child: Row(
    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //           children: [
    //             Row(
    //               children: [
    //                 _buildColorButton(Colors.black),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(0, 0, 139, 1)),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(255, 0, 0, 1)),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(35, 171, 35, 1)),
    //               ],
    //             ),
    //             if (hasSignature) _buildClearButton(),
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );

    // if (!isDrawingMode) return const SizedBox.shrink();

    // return Container(
    //   padding: const EdgeInsets.only(top: 8),
    //   child: Column(
    //     children: [
    //       Expanded(
    //         child: Container(
    //           key: _gridKey,
    //           decoration: const BoxDecoration(
    //             color: AppColors.brandNeutral50,
    //           ),
    //           child: ClipRect(
    //             child: Stack(
    //               children: [
    //                 CustomPaint(
    //                   painter: GridPainter(),
    //                   size: const Size(double.infinity, double.infinity),
    //                 ),
    //                 Positioned(
    //                   left: 12,
    //                   right: 12,
    //                   bottom: 12,
    //                   child: Container(
    //                     height: _lineHeight,
    //                     color: AppColors.brandNeutral500,
    //                   ),
    //                 ),
    //                 GestureDetector(
    //                   onPanStart: (details) {
    //                     if (_isPointWithinBounds(
    //                         details.globalPosition, context)) {
    //                       final RenderBox renderBox = _gridKey.currentContext
    //                           ?.findRenderObject() as RenderBox;
    //                       final localPosition =
    //                           renderBox.globalToLocal(details.globalPosition);
    //                       setState(() => currentLine = [localPosition]);
    //                     }
    //                   },
    //                   onPanUpdate: (details) {
    //                     if (_isPointWithinBounds(
    //                             details.globalPosition, context) &&
    //                         currentLine.isNotEmpty) {
    //                       final RenderBox renderBox = _gridKey.currentContext
    //                           ?.findRenderObject() as RenderBox;
    //                       final localPosition =
    //                           renderBox.globalToLocal(details.globalPosition);
    //                       setState(() => currentLine.add(localPosition));
    //                     }
    //                   },
    //                   onPanEnd: (_) {
    //                     if (currentLine.isNotEmpty) {
    //                       ref
    //                           .read(signatureProvider.notifier)
    //                           .addSignatureStroke(List.from(currentLine));
    //                       setState(() => currentLine = []);
    //                     }
    //                   },
    //                   child: CustomPaint(
    //                     painter: SignaturePainter(
    //                       lines: [...?activeSignature?.points, currentLine],
    //                       color: activeSignature?.color ?? Colors.black,
    //                       strokeWidth: _strokeWidth,
    //                     ),
    //                     size: const Size(double.infinity, double.infinity),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ),
    //       ),
    //       Container(
    //         color: Colors.white,
    //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    //         child: Row(
    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //           children: [
    //             Row(
    //               children: [
    //                 _buildColorButton(Colors.black),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(0, 0, 139, 1)),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(255, 0, 0, 1)),
    //                 const SizedBox(width: 16),
    //                 _buildColorButton(const Color.fromRGBO(35, 171, 35, 1)),
    //               ],
    //             ),
    //             if (hasSignature) _buildClearButton(),
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }

  Widget _buildClearButton() {
    return GestureDetector(
      onTap: () {
        ref.read(signatureProvider.notifier).startDrawSignature(
              ref.read(signatureProvider).isInitials ? 'Initials' : 'Signature',
            );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: B3Medium(
              text: _clearButtonText,
              color: AppColors.brandNeutral900,
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              height: 2,
              width: 35,
              decoration: BoxDecoration(
                color: AppColors.brandNeutral900,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorButton(Color color) {
    final currentColor = ref.watch(signatureProvider).activeSignature?.color;
    final isSelected = currentColor == color;

    return GestureDetector(
      onTap: () =>
          ref.read(signatureProvider.notifier).updateDrawingColor(color),
      child: Container(
        width: isSelected ? 24 : 18,
        height: isSelected ? 24 : 18,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: color,
            width: isSelected ? 1 : 0,
          ),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

class SignaturePainter extends CustomPainter {
  final List<List<Offset>> lines;
  final Color color;
  final double strokeWidth;

  SignaturePainter({
    required this.lines,
    required this.color,
    this.strokeWidth = 2.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    for (final line in lines) {
      if (line.length < 2) continue;
      for (int i = 0; i < line.length - 1; i++) {
        canvas.drawLine(line[i], line[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(SignaturePainter oldDelegate) =>
      oldDelegate.lines != lines ||
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth;
}

class GridPainter extends CustomPainter {
  final Color backgroundColor;

  GridPainter({this.backgroundColor = AppColors.brandNeutral50});

  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;

    canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height), backgroundPaint);

    final gridPaint = Paint()
      ..color = AppColors.brandNeutral200
      ..strokeWidth = 1
      ..style = PaintingStyle.fill;

    const double spacing = 8.0;
    const double dotRadius = 1;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, gridPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
