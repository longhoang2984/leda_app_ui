import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/widgets/app_circle_icon_button.dart';
import 'package:leda_app/features/notifications/presentation/widgets/message_notification_item.dart';
import 'package:leda_app/features/notifications/presentation/widgets/notification_item.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

enum NotificationType { call, message, photo }

extension NotificationTypeExtension on NotificationType {
  AssetGenImage get icon {
    return switch (this) {
      NotificationType.call => AppAssets.images.icVideo,
      NotificationType.message => AppAssets.images.icMsg,
      NotificationType.photo => AppAssets.images.icNotiPhoto,
    };
  }

  String title(String personName) {
    return switch (this) {
      NotificationType.call => LocaleKeys.person_just_called.tr(
        namedArgs: {'person': personName},
      ),
      NotificationType.message => LocaleKeys.person_just_sent_a_message.tr(
        namedArgs: {'person': personName},
      ),
      NotificationType.photo => LocaleKeys.person_added_photo.tr(
        namedArgs: {'person': personName},
      ),
    };
  }
}

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key, required this.sheetHeight});

  final double sheetHeight;

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  // Animation values and duration
  final Duration _duration = const Duration(milliseconds: 300);
  late double _sheetBottomPosition; // Initial position off-screen

  @override
  void initState() {
    super.initState();
    _sheetBottomPosition = -widget.sheetHeight;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAnimation(true);
    });
  }

  void _startAnimation(bool isOpening) {
    setState(() {
      _sheetBottomPosition = isOpening ? 0.0 : -widget.sheetHeight;
    });
  }

  void _closeSettings() async {
    _startAnimation(false);

    await Future.delayed(_duration);

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      borderRadius: BorderRadius.only(topRight: Radius.circular(60)),
      child: Scaffold(
        backgroundColor: Colors.black.withValues(alpha: 0.8),
        extendBodyBehindAppBar: true,
        extendBody: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          actions: [_buildAnimatedButton()],
          actionsPadding: EdgeInsets.only(right: 16),
        ),
        body: Stack(children: <Widget>[_buildSlidingSheet(context)]),
      ),
    );
  }

  Widget _buildSlidingSheet(BuildContext context) {
    return AnimatedPositioned(
      duration: _duration,
      curve: Curves.easeInOut,
      left: 0,
      right: 0,
      bottom: _sheetBottomPosition,
      height: widget.sheetHeight,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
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
                    LocaleKeys.activity.tr(),
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: AppFonts.raleway,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.blackGray,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(index != 0 ? 5 : 20),
                              topRight: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                              bottomLeft: Radius.circular(index != 2 ? 5 : 20),
                            ),
                          ),
                          child: index == 1
                              ? MessageNotificationItem(
                                  onMessageSent: (message) {},
                                )
                              : index == 0
                              ? NotificationItem(
                                  personName: 'John Doe',
                                  time: '12:00',
                                  imageUrl:
                                      'https://picsum.photos/200?random=1',
                                  notificationType: NotificationType.call,
                                )
                              : NotificationItem(
                                  personName: 'John Doe',
                                  time: '12:00',
                                  imageUrl:
                                      'https://picsum.photos/200?random=1',
                                  notificationType: NotificationType.photo,
                                ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(height: 10);
                      },
                      itemCount: 3,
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
}
