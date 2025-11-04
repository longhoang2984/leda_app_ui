import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';

class AppCheckButton extends StatelessWidget {
  const AppCheckButton({
    super.key,
    required this.onTap,
    required this.height,
    required this.borderRadius,
    this.isEnabled = true,
    this.showGradient = false,
  });

  final VoidCallback onTap;
  final double height;
  final BorderRadius borderRadius;
  final bool isEnabled;
  final bool showGradient;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        height: height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: showGradient ? null : AppColors.white,
          gradient: showGradient ? gradient : null,
          borderRadius: borderRadius,
        ),
        child: Center(
          child: SizedBox(
            height: 10,
            width: 20,
            child: AppAssets.images.icCheckmark.image(
              fit: BoxFit.contain,
              color: showGradient ? AppColors.white : AppColors.pink,
            ),
          ),
        ),
      ),
    );
  }
}
