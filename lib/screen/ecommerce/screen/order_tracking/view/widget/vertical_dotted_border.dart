import 'package:flutter/material.dart';

class VerticalDottedBorderPainter extends CustomPainter {
  final Color color;
  final double dotWidth;
  final double dotHeight;
  final double gap;

  VerticalDottedBorderPainter({
    required this.color,
    this.dotWidth = 1.0,
    this.dotHeight = 3.0,
    this.gap = 3.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = color
      ..strokeWidth = dotWidth
      ..style = PaintingStyle.stroke;

    double totalGap = dotHeight + gap;
    for (double i = 0; i < size.height; i += totalGap) {
      canvas.drawLine(
        Offset(0, i),
        Offset(0, i + dotHeight),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
