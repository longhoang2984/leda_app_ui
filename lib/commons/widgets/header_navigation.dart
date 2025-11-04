import 'package:flutter/material.dart';
import 'package:leda_app/commons/widgets/app_circle_icon_button.dart';
import 'package:leda_app/features/notifications/presentation/pages/notification_page.dart';
import 'package:leda_app/features/settings/presentation/pages/settings_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';

class AppHeaderNavigation extends StatefulWidget {
  const AppHeaderNavigation({
    super.key,
    required this.title,
    this.titleStyle,
    this.centerWidget,
    required this.topNotch,
  });

  final String title;
  final TextStyle? titleStyle;
  final Widget? centerWidget;
  final double topNotch;

  @override
  State<AppHeaderNavigation> createState() => _AppHeaderNavigationState();
}

class _AppHeaderNavigationState extends State<AppHeaderNavigation> {
  bool _isSettingsOpen = false;
  bool _isNotificationOpen = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        AppCircleIconButton(
          icon: _buildAnimatedButton(
            AppAssets.images.icSettings,
            _isSettingsOpen,
          ),
          iconSize: 40,
          title: '',
          onTap: () {
            setState(() {
              _isSettingsOpen = !_isSettingsOpen;
            });
            _togglePage(
              SettingsPage(
                sheetHeight:
                    MediaQuery.of(context).size.height - widget.topNotch - 80,
              ),
            );
            setState(() {
              _isSettingsOpen = !_isSettingsOpen;
            });
          },
        ),
        const SizedBox(width: 10),
        Expanded(
          child:
              widget.centerWidget ??
              Text(
                widget.title,
                style:
                    widget.titleStyle ??
                    TextStyle(
                      color: AppColors.white,
                      fontFamily: AppFonts.raleway,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                textAlign: TextAlign.center,
              ),
        ),
        const SizedBox(width: 10),
        AppCircleIconButton(
          icon: _buildAnimatedButton(
            AppAssets.images.icNotification,
            _isNotificationOpen,
          ),
          iconSize: 40,
          title: '',
          onTap: () {
            setState(() {
              _isNotificationOpen = !_isNotificationOpen;
            });
            _togglePage(
              NotificationPage(
                sheetHeight:
                    MediaQuery.of(context).size.height - widget.topNotch - 80,
              ),
            );
            setState(() {
              _isNotificationOpen = !_isNotificationOpen;
            });
          },
        ),
      ],
    );
  }

  Widget _buildAnimatedButton(AssetGenImage icon, bool isOpen) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return ScaleTransition(scale: animation, child: child);
      },
      child: isOpen
          ? AppAssets.images.icClose.image(
              height: 20,
              width: 20,
              color: AppColors.blackGray,
            )
          : icon.image(height: 20, width: 20, color: AppColors.blackGray),
    );
  }

  Future<void> _togglePage(Widget page) async {
    await Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: true,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },

        pageBuilder: (context, animation, secondaryAnimation) {
          return page;
        },
      ),
    );
  }
}
