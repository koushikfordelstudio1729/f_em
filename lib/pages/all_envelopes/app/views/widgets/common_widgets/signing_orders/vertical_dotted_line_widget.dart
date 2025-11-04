import 'package:flutter/material.dart';

class VerticalDottedLineWidget extends CustomPainter {
 @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0xFFD1D5DB)
      ..strokeWidth = 2;

    double startY = 0;
    const double dashHeight = 5; // Height of each dash
    const double gap = 3;        // Gap between dashes

    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY), 
        Offset(0, startY + dashHeight), 
        paint,
      );
      startY += dashHeight + gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
