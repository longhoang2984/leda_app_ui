import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_circle_check_button.dart';
import 'package:leda_app/commons/widgets/app_range_slider.dart';
import 'package:leda_app/commons/widgets/app_slider.dart';
import 'package:leda_app/features/select_interests/presentation/pages/select_interests_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

enum RelationshipType { oneNight, longTerm, settlement }

extension RelationshipTypeExtension on RelationshipType {
  String get name {
    return switch (this) {
      RelationshipType.oneNight => LocaleKeys.one_night.tr(),
      RelationshipType.longTerm => LocaleKeys.long_term.tr(),
      RelationshipType.settlement => LocaleKeys.settlement.tr(),
    };
  }

  AssetGenImage get icon {
    return switch (this) {
      RelationshipType.oneNight => AppAssets.images.icOnenight,
      RelationshipType.longTerm => AppAssets.images.icLongterm,
      RelationshipType.settlement => AppAssets.images.icSettlement,
    };
  }
}

class LookingForPage extends StatefulWidget {
  const LookingForPage({super.key});

  @override
  State<LookingForPage> createState() => _LookingForPageState();
}

class _LookingForPageState extends State<LookingForPage> {
  int minAge = 18;
  int maxAge = 50;
  int distance = 10;
  int minHeight = 150;
  int maxHeight = 180;
  int minWeight = 40;
  int maxWeight = 80;
  RelationshipType relationshipType = RelationshipType.longTerm;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.black,
      appBar: _appBar(context),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    LocaleKeys.select_your_type.tr(),
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: AppFonts.raleway,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                _ageSection(),
                const SizedBox(height: 5),
                _distanceSection(),
                const SizedBox(height: 5),
                _heightSection(),
                const SizedBox(height: 5),
                _weightSection(),
              ],
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _relationshipSection(),
            ),
          ],
        ),
      ),
    );
  }

  Container _relationshipSection() {
    return Container(
      height: 240,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.only(topRight: Radius.circular(60)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                LocaleKeys.looking_for.tr(),
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: AppFonts.raleway,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 123,
              child: Row(
                children: <Widget>[
                  const Spacer(),
                  _relationshipItem(RelationshipType.oneNight),
                  _relationshipItem(RelationshipType.longTerm),
                  _relationshipItem(RelationshipType.settlement),
                  const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column _weightSection() {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: <Widget>[
              Text(
                LocaleKeys.weight.tr(),
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: AppFonts.raleway,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '$minWeight-$maxWeight kg',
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: AppRangeSlider(
            min: 40,
            max: 120,
            values: RangeValues(minWeight.toDouble(), maxWeight.toDouble()),
            gradientColors: gradient.colors,
            overlayColor: AppColors.white.withValues(alpha: 0.1),
            inactiveTrackColor: AppColors.white.withValues(alpha: 0.1),
            onChanged: (RangeValues values) {
              minWeight = values.start.toInt();
              maxWeight = values.end.toInt();
              setState(() {});
            },
          ),
        ),
      ],
    );
  }

  Column _heightSection() {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: <Widget>[
              Text(
                LocaleKeys.height.tr(),
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: AppFonts.raleway,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '$minHeight-${maxHeight}cm',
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: AppRangeSlider(
            min: 130,
            max: 220,
            values: RangeValues(minHeight.toDouble(), maxHeight.toDouble()),
            gradientColors: gradient.colors,
            overlayColor: AppColors.white.withValues(alpha: 0.1),
            inactiveTrackColor: AppColors.white.withValues(alpha: 0.1),
            onChanged: (RangeValues values) {
              minHeight = values.start.toInt();
              maxHeight = values.end.toInt();
              setState(() {});
            },
          ),
        ),
      ],
    );
  }

  Column _distanceSection() {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: <Widget>[
              Text(
                LocaleKeys.distance.tr(),
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: AppFonts.raleway,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '$distance km',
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: AppSlider(
            value: distance.toDouble(),
            min: 1,
            max: 30,
            gradientColors: gradient.colors,
            overlayColor: AppColors.white.withValues(alpha: 0.1),
            inactiveTrackColor: AppColors.white.withValues(alpha: 0.1),
            onChanged: (double value) {
              distance = value.toInt();
              setState(() {});
            },
            thumbColor: AppColors.white,
            trackHeight: 4,
          ),
        ),
      ],
    );
  }

  Column _ageSection() {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: <Widget>[
              Text(
                LocaleKeys.age.tr(),
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: AppFonts.raleway,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '+$minAge-$maxAge',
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: AppRangeSlider(
            min: 18,
            max: 50,
            values: RangeValues(minAge.toDouble(), maxAge.toDouble()),
            gradientColors: gradient.colors,
            overlayColor: AppColors.white.withValues(alpha: 0.1),
            inactiveTrackColor: AppColors.white.withValues(alpha: 0.1),
            onChanged: (RangeValues values) {
              minAge = values.start.toInt();
              maxAge = values.end.toInt();
              setState(() {});
            },
            thumbColor: AppColors.white,
            trackHeight: 1,
            thumbRadius: 10,
          ),
        ),
      ],
    );
  }

  Container _relationshipItem(RelationshipType type) {
    bool isSelected = relationshipType == type;
    return Container(
      height: 130,
      width: 114,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          type.icon.image(
            height: 40,
            width: 40,
            color: isSelected ? AppColors.pink : AppColors.white,
          ),
          const SizedBox(height: 10),
          Text(
            type.name,
            style: TextStyle(
              color: isSelected ? AppColors.black : AppColors.white,
              fontFamily: AppFonts.raleway,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  AppBar _appBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: AppAssets.images.icArrowLeft.image(
          height: 12,
          width: 12,
          color: AppColors.pink,
        ),
      ),
      title: Text(
        LocaleKeys.type.tr(),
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
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => SelectInterestsPage()),
            );
          },
          showGradient: true,
          height: 30,
        ),
      ],
      actionsPadding: EdgeInsets.only(right: 16),
    );
  }
}
