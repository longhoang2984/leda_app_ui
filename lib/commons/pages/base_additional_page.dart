import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';

import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';

class BaseAdditionalPage extends StatelessWidget {
  const BaseAdditionalPage({
    super.key,
    required this.iconPath,
    required this.title,
    required this.description,
    required this.showAppBar,
    this.appBarTitle,
    this.body,
    this.actionButton,
    this.subActionButton,
    this.footer,
    this.showFullScreen = false,
  });

  final String iconPath;
  final String? appBarTitle;
  final String title;
  final String description;
  final bool showAppBar;
  final Widget? body;
  final Widget? actionButton;
  final Widget? subActionButton;
  final Widget? footer;
  final bool showFullScreen;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: showAppBar
          ? AppBar(
              automaticallyImplyLeading: !showFullScreen,
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: showFullScreen
                  ? null
                  : IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: AppAssets.images.icArrowLeft.image(
                        height: 12,
                        width: 12,
                        color: AppColors.white,
                      ),
                    ),
              title: Text(
                appBarTitle ?? '',
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: AppFonts.raleway,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          : null,
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: SizedBox(
                          height: 30,
                          width: 30,
                          child: Image.asset(iconPath, color: AppColors.white),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      title,
                      style: TextStyle(
                        color: AppColors.white,
                        fontFamily: AppFonts.raleway,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(width: 15),
                    Flexible(
                      child: Text(
                        description,
                        style: TextStyle(
                          color: AppColors.white,
                          fontFamily: AppFonts.raleway,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 15),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    ColoredBox(
                      color: AppColors.white.withValues(alpha: 0.25),
                      child: SizedBox(height: 2, width: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: body,
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: actionButton,
                ),
                if (subActionButton != null)
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 10,
                      left: 20,
                      right: 20,
                    ),
                    child: subActionButton,
                  ),
              ],
            ),
            if (footer != null)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 40),
                    child: footer,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
