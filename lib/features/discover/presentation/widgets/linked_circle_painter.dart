import 'package:flutter/material.dart';
import 'package:leda_app/gen/colors.gen.dart';

class LinkedCirclesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Rect gradientRect = Offset.zero & size;
    final Gradient gradient = LinearGradient(
      colors: [
        AppColors.black.withValues(alpha: 0.10),
        AppColors.black.withValues(alpha: 0.25),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
    Paint paint = Paint()
      ..shader = gradient.createShader(gradientRect)
      ..style = PaintingStyle.fill;

    double cornerRadius = size.height / 2;

    Path path = Path();
    path.moveTo(size.width / 2 - 20, 20);
    path.cubicTo(
      size.width / 2 - 20,
      20,
      size.width / 2 - 10,
      30,
      size.width / 2 + 0,
      30,
    );

    path.cubicTo(
      size.width / 2,
      30,
      size.width / 2 + 10,
      30,
      size.width / 2 + 20,
      20,
    );
    path.lineTo(size.width / 2 + 20, 20);
    path.lineTo(size.width / 2 + 20, size.height - 20);
    path.cubicTo(
      size.width / 2 + 20,
      size.height - 20,
      size.width / 2 + 10,
      size.height - 30,
      size.width / 2,
      size.height - 30,
    );

    path.cubicTo(
      size.width / 2,
      size.height - 30,
      size.width / 2 - 10,
      size.height - 30,
      size.width / 2 - 20,
      size.height - 20,
    );

    path.moveTo(cornerRadius, cornerRadius);
    path.addOval(
      Rect.fromCircle(
        center: Offset(cornerRadius, cornerRadius),
        radius: cornerRadius,
      ),
    );
    path.moveTo(size.width - cornerRadius, cornerRadius);
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width - cornerRadius, cornerRadius),
        radius: cornerRadius,
      ),
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
