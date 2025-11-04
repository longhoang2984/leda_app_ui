import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/widgets/app_circle_icon_button.dart';
import 'package:leda_app/commons/widgets/app_switch.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.sheetHeight});

  final double sheetHeight;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Animation values and duration
  final Duration _duration = const Duration(milliseconds: 300);
  late double _sheetBottomPosition; // Initial position off-screen

  @override
  void initState() {
    super.initState();
    _sheetBottomPosition = -widget.sheetHeight;
    // Schedule the initial animation after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAnimation(true);
    });
  }

  // Function to start/reverse the animation
  void _startAnimation(bool isOpening) {
    setState(() {
      _sheetBottomPosition = isOpening ? 0.0 : -widget.sheetHeight;
    });
  }

  // Function to handle closing and popping the route
  void _closeSettings() async {
    // 1. Start the closing animation
    _startAnimation(false);

    // 2. Wait for the animation to finish
    await Future.delayed(_duration);

    // 3. Pop the route to return to the profile screen
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    // The Material is important for proper themed visuals
    return Material(
      type: MaterialType.transparency, // Allows the underlying screen to show
      borderRadius: BorderRadius.only(topRight: Radius.circular(60)),
      child: Scaffold(
        backgroundColor: Colors.black.withValues(alpha: 0.5),
        extendBodyBehindAppBar: true,
        extendBody: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: _buildAnimatedButton(),
          ),
        ),
        body: Stack(children: <Widget>[_buildSlidingSettingsSheet(context)]),
      ),
    );
  }

  Widget _buildSlidingSettingsSheet(BuildContext context) {
    // The bottom sheet will slide up from the very bottom of the entire screen
    return AnimatedPositioned(
      duration: _duration,
      curve: Curves.easeInOut,
      left: 0,
      right: 0,
      bottom: _sheetBottomPosition,
      height: widget.sheetHeight,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.black.withValues(alpha: 0.8),
            borderRadius: BorderRadius.only(topRight: Radius.circular(60)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    LocaleKeys.settings.tr(),
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: AppFonts.raleway,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildSettingsItem(
                    title: LocaleKeys.general_settings.tr(),
                    iconPath: AppAssets.images.icSettings.path,
                  ),
                  const SizedBox(height: 20),
                  _buildSettingsItem(
                    title: LocaleKeys.push_notifications.tr(),
                    iconPath: AppAssets.images.icNotification.path,
                    trailing: AppSwitch(
                      value: true,
                      onChanged: (value) {},
                      activeColor: AppColors.main,
                      inactiveColor: AppColors.white.withValues(alpha: 0.25),
                    ),
                    subtitle: LocaleKeys.status_on.tr(),
                  ),
                  const SizedBox(height: 20),
                  _buildSettingsItem(
                    title: LocaleKeys.dark_mode.tr(),
                    iconPath: AppAssets.images.icTheme.path,
                    trailing: AppSwitch(
                      value: false,
                      onChanged: (value) {},
                      activeColor: AppColors.main,
                      inactiveColor: AppColors.white.withValues(alpha: 0.25),
                    ),
                    subtitle: LocaleKeys.status_off.tr(),
                  ),
                  const SizedBox(height: 20),
                  _buildSettingsItem(
                    title: LocaleKeys.extra_security.tr(),
                    iconPath: AppAssets.images.icLock.path,
                    trailing: AppSwitch(
                      value: false,
                      onChanged: (value) {},
                      activeColor: AppColors.main,
                      inactiveColor: AppColors.white.withValues(alpha: 0.25),
                    ),
                    subtitle: LocaleKeys.status_off.tr(),
                  ),
                  const Spacer(),
                  Text(
                    LocaleKeys.about.tr(),
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: AppFonts.raleway,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    LocaleKeys.faq_and_support.tr(),
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: AppFonts.raleway,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    LocaleKeys.version.tr(namedArgs: {'version': '1.0.0'}),
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: 0.5),
                      fontFamily: AppFonts.raleway,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedButton() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return ScaleTransition(scale: animation, child: child);
      },
      // The icon here is always the close icon (✖️) because the settings are open
      child: AppCircleIconButton(
        icon: AppAssets.images.icClose.image(
          height: 20,
          width: 20,
          color: AppColors.blackGray,
        ),
        title: '',
        onTap: _closeSettings,
        iconSize: 40,
      ),
    );
  }

  Widget _buildSettingsItem({
    required String title,
    required String iconPath,
    Widget? trailing,
    String subtitle = '',
  }) {
    return Row(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: AppColors.white.withValues(alpha: 0.15),
          child: Image.asset(
            iconPath,
            color: AppColors.pink,
            height: 20,
            width: 20,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                title,
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: AppFonts.raleway,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (subtitle.isNotEmpty) const SizedBox(height: 4),
              if (subtitle.isNotEmpty)
                Text(
                  subtitle.toUpperCase(),
                  style: TextStyle(
                    color: AppColors.pink,
                    fontFamily: AppFonts.raleway,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
        trailing ??
            Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 14),
      ],
    );
  }
}
