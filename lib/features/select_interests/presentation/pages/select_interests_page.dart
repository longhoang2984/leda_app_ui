import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/widgets/app_check_button.dart';
import 'package:leda_app/commons/widgets/app_circle_check_button.dart';
import 'package:leda_app/features/select_interests/presentation/pages/all_done_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class SelectInterestsPage extends StatefulWidget {
  const SelectInterestsPage({super.key});

  @override
  State<SelectInterestsPage> createState() => _SelectInterestsPageState();
}

class _SelectInterestsPageState extends State<SelectInterestsPage> {
  List<Interests> selectedInterests = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          LocaleKeys.interests.tr(),
          style: TextStyle(
            color: AppColors.white,
            fontFamily: AppFonts.raleway,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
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
        actions: [
          AppCircleCheckButton(
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => AllDonePage()),
                (route) => route.isFirst,
              );
            },
            showGradient: true,
            height: 30,
          ),
        ],
        actionsPadding: EdgeInsets.only(right: 16),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                LocaleKeys.select_interests.tr(),
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: AppFonts.raleway,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  padding: EdgeInsets.only(top: 10),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 108 / 164,
                    mainAxisSpacing: 5,
                    crossAxisSpacing: 5,
                  ),
                  itemCount: Interests.values.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedInterests.contains(
                      Interests.values[index],
                    );
                    return GestureDetector(
                      onTap: () {
                        if (isSelected) {
                          selectedInterests.remove(Interests.values[index]);
                        } else {
                          selectedInterests.add(Interests.values[index]);
                        }
                        setState(() {});
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(Interests.values[index].iconPath),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              top: 0,
                              bottom: 0,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.pink.withValues(alpha: 0.5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 10,
                              right: 10,
                              bottom: 10,
                              child: Text(
                                Interests.values[index].name,
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontFamily: AppFonts.raleway,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            if (isSelected)
                              Positioned(
                                right: 10,
                                top: 10,
                                child: SizedBox(
                                  width: 30,
                                  child: AppCheckButton(
                                    onTap: () {},
                                    isEnabled: false,
                                    height: 30,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum Interests {
  artAndDesign,
  tvAndMusic,
  tech,
  food,
  animals,
  fitnessAndHealth,
  cars,
  sports,
  books,
}

extension InterestsExtension on Interests {
  String get name {
    return switch (this) {
      Interests.artAndDesign => LocaleKeys.art_and_design.tr(),
      Interests.tvAndMusic => LocaleKeys.tv_and_music.tr(),
      Interests.tech => LocaleKeys.tech.tr(),
      Interests.books => LocaleKeys.books.tr(),
      Interests.fitnessAndHealth => LocaleKeys.fitness_and_health.tr(),
      Interests.food => LocaleKeys.food.tr(),
      Interests.sports => LocaleKeys.sports.tr(),
      Interests.animals => LocaleKeys.animals.tr(),
      Interests.cars => LocaleKeys.cars.tr(),
    };
  }

  String get iconPath {
    return switch (this) {
      Interests.artAndDesign => AppAssets.images.bgArt.path,
      Interests.tvAndMusic => AppAssets.images.bgTv.path,
      Interests.tech => AppAssets.images.bgTech.path,
      Interests.books => AppAssets.images.bgBooks.path,
      Interests.fitnessAndHealth => AppAssets.images.bgFitness.path,
      Interests.food => AppAssets.images.bgFood.path,
      Interests.sports => AppAssets.images.bgSport.path,
      Interests.animals => AppAssets.images.bgAnimals.path,
      Interests.cars => AppAssets.images.bgCars.path,
    };
  }
}
