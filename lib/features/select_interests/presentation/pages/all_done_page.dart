import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/pages/base_additional_page.dart';
import 'package:leda_app/commons/widgets/app_circle_icon_button.dart';
import 'package:leda_app/features/home/presentation/pages/home_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class AllDonePage extends StatelessWidget {
  const AllDonePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseAdditionalPage(
      showFullScreen: true,
      iconPath: AppAssets.images.icDone.path,
      title: LocaleKeys.all_done.tr(),
      description: '',
      showAppBar: true,
      body: const SizedBox(),
      footer: AppCircleIconButton(
        title: LocaleKeys.start_swiping.tr(),
        icon: AppAssets.images.icArrowRight.image(height: 24, width: 24),
        titleStyle: TextStyle(
          color: AppColors.white,
          fontFamily: AppFonts.raleway,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        onTap: () async {
          Navigator.of(context).popUntil((route) => route.isFirst);
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        },
      ),
    );
  }
}
