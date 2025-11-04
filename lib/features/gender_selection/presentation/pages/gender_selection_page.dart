import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_circle_check_button.dart';
import 'package:leda_app/features/gender_selection/presentation/widgets/gender_clipper.dart';
import 'package:leda_app/features/profile_info/presentation/pages/profile_info_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class GenderSelectionPage extends StatefulWidget {
  const GenderSelectionPage({super.key});

  @override
  State<GenderSelectionPage> createState() => _GenderSelectionPageState();
}

class _GenderSelectionPageState extends State<GenderSelectionPage> {
  bool isMale = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _appBar(context),
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: Stack(
          children: [
            Positioned(
              top: MediaQuery.of(context).size.height / 2 - 60,
              left: 0,
              right: 0,
              bottom: 0,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isMale = true;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isMale ? AppColors.black : Colors.transparent,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(60),
                    ),
                  ),
                  child: _genderButton(
                    isSelected: isMale,
                    title: LocaleKeys.gender_male.tr(),
                    icon: AppAssets.images.icMale,
                    topPadding: 60,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              bottom: MediaQuery.of(context).size.height / 2 - 60,
              child: ClipPath(
                clipper: GenderClipper(),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isMale = false;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isMale ? null : AppColors.black,
                      gradient: isMale ? gradient : null,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(60),
                      ),
                    ),
                    child: _genderButton(
                      isSelected: !isMale,
                      title: LocaleKeys.gender_female.tr(),
                      icon: AppAssets.images.icFemale,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  AppBar _appBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: AppAssets.images.icArrowLeft.image(
          height: 12,
          width: 12,
          color: isMale ? AppColors.white : AppColors.pink,
        ),
      ),
      title: Text(
        LocaleKeys.select_gender.tr(),
        style: TextStyle(
          color: AppColors.white,
          fontFamily: AppFonts.raleway,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [
        AppCircleCheckButton(
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => ProfileInfoPage()));
          },
          height: 30,
          showGradient: !isMale,
        ),
      ],
      actionsPadding: EdgeInsets.only(right: 16),
    );
  }

  Column _genderButton({
    required bool isSelected,
    required String title,
    required AssetGenImage icon,
    double topPadding = 0,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (topPadding > 0) SizedBox(height: topPadding),
        SizedBox(
          height: 112,
          width: 112,
          child: Stack(
            children: <Widget>[
              Container(
                height: 112,
                width: 112,
                decoration: BoxDecoration(
                  color: isSelected
                      ? null
                      : AppColors.white.withValues(alpha: 0.25),
                  gradient: isSelected ? gradient : null,
                  borderRadius: BorderRadius.circular(112 / 2),
                ),
                child: Center(
                  child: icon.image(
                    fit: BoxFit.contain,
                    height: 60,
                    color: AppColors.white,
                  ),
                ),
              ),
              if (isSelected)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: gradient,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.black, width: 2),
                    ),
                    child: Center(
                      child: SizedBox(
                        width: 15,
                        height: 15,
                        child: AppAssets.images.icCheckmark.image(
                          fit: BoxFit.contain,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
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
    );
  }
}
