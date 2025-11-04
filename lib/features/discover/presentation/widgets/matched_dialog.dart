import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_circle_icon_button.dart';
import 'package:leda_app/commons/widgets/app_image.dart';
import 'package:leda_app/features/chat/presentation/pages/chat_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class MatchedDialog {
  const MatchedDialog({
    required this.personName,
    required this.personProfilePhoto,
    required this.personId,
    required this.yourName,
    required this.yourProfilePhoto,
    required this.yourId,
  });

  final String personName;
  final String personProfilePhoto;
  final String personId;
  final String yourName;
  final String yourProfilePhoto;
  final String yourId;

  Future<void> show(BuildContext context) async {
    return showDialog(
      context: context,
      useRootNavigator: true,
      barrierDismissible: false,
      useSafeArea: false,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            gradient: gradient,
            // borderRadius: BorderRadius.circular(60),
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: <Widget>[
                      const Spacer(),
                      SizedBox(
                        width: 200,
                        height: 120,
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              child: SizedBox(
                                width: 120,
                                height: 120,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                      120 / 2,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: AppImage(
                                      imgUrl: personProfilePhoto,
                                      fit: BoxFit.cover,
                                      height: 110,
                                      width: 110,
                                      boxShape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              left: 0,
                              child: SizedBox(
                                width: 120,
                                height: 120,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: gradient,
                                    borderRadius: BorderRadius.circular(
                                      120 / 2,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: AppImage(
                                      imgUrl: yourProfilePhoto,
                                      fit: BoxFit.cover,
                                      height: 110,
                                      width: 110,
                                      boxShape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    LocaleKeys.matched.tr(),
                    style: TextStyle(
                      fontFamily: AppFonts.raleway,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    LocaleKeys.you_like_each_other.tr(
                      namedArgs: {'person': personName},
                    ),
                    style: TextStyle(
                      fontFamily: AppFonts.raleway,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ColoredBox(
                    color: AppColors.white.withValues(alpha: 0.5),
                    child: SizedBox(height: 4, width: 20),
                  ),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 30,
                child: SafeArea(
                  top: false,
                  child: AppCircleIconButton(
                    icon: AppAssets.images.icChat.image(
                      height: 25,
                      width: 25,
                      color: AppColors.pink,
                    ),
                    iconSize: 60,
                    title: LocaleKeys.text.tr(),
                    backgroundColor: AppColors.white,
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => ChatPage()),
                      );
                    },
                    titleStyle: TextStyle(
                      fontFamily: AppFonts.raleway,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
