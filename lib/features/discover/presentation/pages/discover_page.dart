import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_circle_icon_button.dart';
import 'package:leda_app/commons/widgets/app_image.dart';
import 'package:leda_app/commons/widgets/header_navigation.dart';
import 'package:leda_app/features/discover/presentation/widgets/linked_circle_painter.dart';
import 'package:leda_app/features/discover/presentation/widgets/matched_dialog.dart';
import 'package:leda_app/features/discover/presentation/widgets/premium_dialog.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  late CardSwiperController cardSwiperController;
  @override
  void initState() {
    super.initState();
    cardSwiperController = CardSwiperController();
  }

  @override
  void dispose() {
    cardSwiperController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: AppHeaderNavigation(
          title: 'Leda',
          titleStyle: TextStyle(
            color: AppColors.white,
            fontFamily: AppFonts.keyline,
            fontSize: 40,
            fontWeight: FontWeight.w700,
          ),
          topNotch: MediaQuery.of(context).padding.top,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: MediaQuery.of(context).size.width - 60,
                height: MediaQuery.of(context).size.height / 2,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.images.bgCards.path),
                    fit: BoxFit.contain,
                  ),
                ),
                child: Center(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height / 2,
                    width: MediaQuery.of(context).size.width - 80,
                    child: _cardUI(),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              _actionButtons(context),
              const SizedBox(height: 90),
            ],
          ),
        ),
      ),
    );
  }

  SizedBox _actionButtons(BuildContext context) {
    return SizedBox(
      height: 130,
      child: Stack(
        children: [
          Row(
            children: [
              const Spacer(),
              SizedBox(
                width: 240,
                height: 114,
                child: CustomPaint(
                  painter: LinkedCirclesPainter(),
                  child: Row(
                    children: [
                      const SizedBox(width: 10),
                      AppCircleIconButton(
                        icon: AppAssets.images.icClose.image(
                          height: 25,
                          width: 25,
                        ),
                        iconSize: 95,
                        title: '',
                        backgroundColor: AppColors.white.withValues(
                          alpha: 0.15,
                        ),
                        onTap: () {
                          cardSwiperController.swipe(CardSwiperDirection.left);
                        },
                      ),
                      const Spacer(),
                      AppCircleIconButton(
                        icon: AppAssets.images.icLike.image(
                          height: 25,
                          width: 25,
                        ),
                        iconSize: 95,
                        title: '',
                        backgroundColor: AppColors.white,
                        onTap: () {
                          cardSwiperController.swipe(CardSwiperDirection.right);

                          MatchedDialog(
                            personName: 'Jane Doe',
                            personProfilePhoto:
                                'https://picsum.photos/200/300?random=1',
                            personId: '1',
                            yourName: 'John Doe',
                            yourProfilePhoto:
                                'https://picsum.photos/200/300?random=2',
                            yourId: '1',
                          ).show(context);
                        },
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppCircleIconButton(
                  icon: AppAssets.images.icResend.image(height: 15, width: 15),
                  iconSize: 35,
                  title: '',
                  backgroundColor: AppColors.black.withValues(alpha: 0.15),
                  onTap: () {
                    PremiumDialog.show(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  CardSwiper _cardUI() {
    return CardSwiper(
      numberOfCardsDisplayed: 2,
      backCardOffset: Offset(0, 0),
      controller: cardSwiperController,
      cardBuilder:
          (
            BuildContext context,
            int index,
            int percentThresholdX,
            int percentThresholY,
          ) {
            return SizedBox(
              height: MediaQuery.of(context).size.height / 2,
              width: MediaQuery.of(context).size.width - 80,
              child: Stack(
                children: [
                  AppImage(
                    imgUrl: 'https://picsum.photos/400/800?random=$index',
                    width: MediaQuery.of(context).size.width - 80,
                    height: MediaQuery.of(context).size.height / 2,
                    fit: BoxFit.cover,
                    boxShape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                        gradient: LinearGradient(
                          colors: [
                            AppColors.black.withValues(alpha: 0.1),
                            AppColors.black.withValues(alpha: 0.5),
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'John Doe',
                              style: TextStyle(
                                color: AppColors.white,
                                fontFamily: AppFonts.raleway,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '20',
                              style: TextStyle(
                                color: AppColors.white.withValues(alpha: 0.6),
                                fontFamily: AppFonts.raleway,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
      cardsCount: 3,
    );
  }
}
