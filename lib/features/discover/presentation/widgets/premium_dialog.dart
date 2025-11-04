import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/widgets/app_check_button.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class PremiumDialog {
  static Future<void> show(BuildContext context) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Stack(
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: SizedBox(
                  height: 150,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 30,
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.blackGray.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(60),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                              const SizedBox(height: 30),
                              Text(
                                LocaleKeys.premium.tr(),
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontFamily: AppFonts.raleway,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w700,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                LocaleKeys.get_more_loving.tr(),
                                style: TextStyle(
                                  color: AppColors.white.withValues(alpha: 0.5),
                                  fontFamily: AppFonts.raleway,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: <Widget>[
                                  const Spacer(),
                                  ColoredBox(
                                    color: AppColors.white.withValues(
                                      alpha: 0.25,
                                    ),
                                    child: SizedBox(height: 2, width: 20),
                                  ),
                                  const Spacer(),
                                ],
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Row(
                          children: [
                            const Spacer(),
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.blackGray,
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: <BoxShadow>[
                                  BoxShadow(
                                    color: AppColors.black.withValues(
                                      alpha: 0.9,
                                    ),
                                    blurRadius: 10,
                                    offset: Offset(0, 10),
                                  ),
                                ],
                              ),
                              height: 60,
                              width: 60,
                              child: Center(
                                child: AppAssets.images.icPremium.image(
                                  height: 20,
                                  width: 20,
                                ),
                              ),
                            ),
                            const Spacer(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.black.withValues(alpha: 0.7),
                ),
                child: Column(
                  children: <Widget>[
                    const SizedBox(height: 30),
                    _premiumItem(LocaleKeys.unlimited_swipes.tr()),
                    const SizedBox(height: 10),
                    _premiumItem(LocaleKeys.rewind_posibility.tr()),
                    const SizedBox(height: 10),
                    _premiumItem(LocaleKeys.daily_hot_picks.tr()),
                    const SizedBox(height: 10),
                    _premiumItem(LocaleKeys.country_select_feature.tr()),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
              AppCheckButton(
                onTap: () {
                  Navigator.of(context).pop();
                },
                height: 60,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(60),
                ),
                showGradient: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Row _premiumItem(String text) {
    return Row(
      children: <Widget>[
        const SizedBox(width: 20),
        AppAssets.images.icCheckmark.image(height: 20, width: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: AppColors.white,
              fontFamily: AppFonts.raleway,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 20),
      ],
    );
  }
}
