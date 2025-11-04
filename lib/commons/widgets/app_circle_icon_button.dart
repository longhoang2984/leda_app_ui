import 'package:flutter/material.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';

class AppCircleIconButton extends StatelessWidget {
  const AppCircleIconButton({
    super.key,
    required this.icon,
    required this.title,
    this.titleStyle,
    required this.onTap,
    this.iconSize,
    this.backgroundColor = AppColors.white,
  });

  final String title;
  final TextStyle? titleStyle;
  final Widget icon;
  final double? iconSize;
  final Color backgroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            height: iconSize ?? 60,
            width: iconSize ?? 60,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular((iconSize ?? 60) / 2),
            ),
            child: Center(child: icon),
          ),
          if (title.isNotEmpty) const SizedBox(height: 10),
          if (title.isNotEmpty)
            Text(
              title,
              style:
                  titleStyle ??
                  TextStyle(
                    fontFamily: AppFonts.raleway,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
            ),
        ],
      ),
    );
  }
}
