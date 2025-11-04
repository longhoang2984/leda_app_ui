import 'package:flutter/material.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.title,
    required this.iconPath,
    required this.onTap,
    this.iconColor,
    this.titleStyle,
  });

  final String title;
  final String iconPath;
  final Color? iconColor;
  final TextStyle? titleStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 40,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              iconPath,
              height: 12,
              width: 12,
              color: iconColor ?? AppColors.white,
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style:
                  titleStyle ??
                  TextStyle(
                    color: AppColors.white,
                    fontFamily: AppFonts.raleway,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
