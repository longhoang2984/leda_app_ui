import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_image.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class MessageNotificationItem extends StatefulWidget {
  const MessageNotificationItem({super.key, required this.onMessageSent});

  final Function(String message) onMessageSent;

  @override
  State<MessageNotificationItem> createState() =>
      _MessageNotificationItemState();
}

class _MessageNotificationItemState extends State<MessageNotificationItem> {
  late bool isExpanded;
  late TextEditingController textController;

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    textController = TextEditingController();
    setState(() {
      isExpanded = false;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
      },
      child: Column(
        children: [
          const SizedBox(height: 20),
          Row(
            children: <Widget>[
              const SizedBox(width: 20),
              SizedBox(
                width: 60,
                height: 60,
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      top: 0,
                      left: 0,
                      child: SizedBox(
                        width: 50,
                        height: 50,
                        child: AppImage(
                          imgUrl: 'https://picsum.photos/200?random=1',
                          height: 50,
                          width: 50,
                          boxShape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: AppColors.blackGray,
                        child: CircleAvatar(
                          radius: 11,
                          backgroundColor: AppColors.pink,
                          child: Container(
                            child: AppAssets.images.icMsg.image(height: 10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                LocaleKeys.person_just_called.tr(
                                  namedArgs: {'person': 'John Doe'},
                                ),
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontFamily: AppFonts.raleway,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '12:00',
                                style: TextStyle(
                                  color: AppColors.white.withValues(alpha: 0.5),
                                  fontFamily: AppFonts.raleway,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        AnimatedRotation(
                          turns: isExpanded ? -0.5 : 0,
                          duration: const Duration(milliseconds: 300),
                          child: SizedBox(
                            width: 14,
                            height: 14,
                            child: AppAssets.images.icArrowDown.image(
                              height: 14,
                              color: AppColors.white.withValues(alpha: 0.5),
                            ),
                          ),
                        ),
                      ],
                    ),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: SizedBox(height: isExpanded ? 5 : 0),
                    ),
                    AnimatedCrossFade(
                      duration: const Duration(milliseconds: 300),
                      crossFadeState: !isExpanded
                          ? CrossFadeState.showFirst
                          : CrossFadeState.showSecond,
                      firstChild: const SizedBox.shrink(),
                      secondChild: Text(
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        style: TextStyle(color: AppColors.pink),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
            ],
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            crossFadeState: !isExpanded
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: const SizedBox.shrink(),
            secondChild: Divider(color: AppColors.white.withValues(alpha: 0.1)),
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            crossFadeState: !isExpanded
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: const SizedBox.shrink(),
            secondChild: SizedBox(
              height: 40,
              child: Row(
                children: <Widget>[
                  const SizedBox(width: 20),
                  AppAssets.images.icEmoji.image(height: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: textController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.blackGray,
                        hintText: LocaleKeys.type_a_message.tr(),
                        hintStyle: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.5),
                          fontFamily: AppFonts.raleway,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 5,
                        ),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                      ),
                      style: TextStyle(
                        color: AppColors.white,
                        fontFamily: AppFonts.raleway,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      widget.onMessageSent(textController.text);
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: gradient,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: AppAssets.images.icSend.image(height: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
