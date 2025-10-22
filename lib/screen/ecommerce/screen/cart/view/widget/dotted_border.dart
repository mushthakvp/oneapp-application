import 'package:flutter/material.dart';

class DottedBorderPainter extends CustomPainter {
  final Color color;
  final double dotWidth;
  final double dotHeight;
  final double borderRadius;

  DottedBorderPainter({
    required this.color,
    required this.dotWidth,
    required this.dotHeight,
    this.borderRadius = 10.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = color
      ..strokeWidth = dotHeight
      ..style = PaintingStyle.stroke;

    double gap = dotWidth * 2;
    for (double i = borderRadius; i < size.width - borderRadius; i += gap) {
      canvas.drawLine(Offset(i, 0), Offset(i + dotWidth, 0), paint);
    }

    for (double i = borderRadius; i < size.width - borderRadius; i += gap) {
      canvas.drawLine(Offset(i, size.height), Offset(i + dotWidth, size.height), paint);
    }

    for (double i = borderRadius; i < size.height - borderRadius; i += gap) {
      canvas.drawLine(Offset(0, i), Offset(0, i + dotHeight), paint);
    }

    for (double i = borderRadius; i < size.height - borderRadius; i += gap) {
      canvas.drawLine(Offset(size.width, i), Offset(size.width, i + dotHeight), paint);
    }

    final rRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    canvas.clipRRect(rRect);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
