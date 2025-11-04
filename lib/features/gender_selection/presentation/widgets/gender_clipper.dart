import 'package:flutter/material.dart';

class GenderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(0, size.height - 120);

    path.arcToPoint(
      Offset(60, size.height - 60),
      radius: Radius.circular(60),
      clockwise: false,
    );

    path.lineTo(size.width - 60, size.height - 60);
    path.arcToPoint(
      Offset(size.width, size.height),
      radius: Radius.circular(60),
      clockwise: true,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
