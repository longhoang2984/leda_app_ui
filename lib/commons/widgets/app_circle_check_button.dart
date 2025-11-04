import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';

class AppCircleCheckButton extends StatelessWidget {
  const AppCircleCheckButton({
    super.key,
    required this.onTap,
    this.height = 40,
    this.showGradient = false,
  });

  final VoidCallback onTap;
  final double height;
  final bool showGradient;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: height,
        height: height,
        decoration: BoxDecoration(
          gradient: showGradient ? gradient : null,
          color: showGradient ? null : AppColors.white,
          borderRadius: BorderRadius.circular(height / 2),
        ),
        child: Center(
          child: SizedBox(
            width: height / 2 - 5,
            height: height / 2 - 5,
            child: AppAssets.images.icCheckmark.image(
              fit: BoxFit.contain,
              color: showGradient ? AppColors.white : AppColors.orange,
            ),
          ),
        ),
      ),
    );
  }
}
