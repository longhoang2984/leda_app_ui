import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_circle_icon_button.dart';
import 'package:leda_app/commons/widgets/app_image.dart';
import 'package:leda_app/commons/widgets/header_navigation.dart';
import 'package:leda_app/features/chat/presentation/pages/chat_page.dart';
import 'package:leda_app/features/profile_info/presentation/pages/profile_info_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, this.userId});
  final String? userId;
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: widget.userId != null
            ? const SizedBox()
            : AppHeaderNavigation(
                title: '',
                topNotch: MediaQuery.of(context).padding.top,
              ),
        leading: widget.userId != null
            ? AppCircleIconButton(
                icon: AppAssets.images.icArrowLeft.image(
                  height: 12,
                  width: 12,
                  color: AppColors.blackGray,
                ),
                title: '',
                onTap: () {
                  Navigator.of(context).pop();
                },
                iconSize: 35,
              )
            : null,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomScrollView(
              physics: const ClampingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 400,
                    width: double.infinity,
                    child: Stack(
                      children: <Widget>[
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 400,
                            color: AppColors.pink,
                            child: CarouselSlider(
                              options: CarouselOptions(
                                viewportFraction: 1,
                                height: 400,
                                autoPlay: true,
                                autoPlayInterval: Duration(seconds: 3),
                                autoPlayAnimationDuration: Duration(
                                  milliseconds: 800,
                                ),
                                autoPlayCurve: Curves.linear,
                                enableInfiniteScroll: true,
                                enlargeCenterPage: false,
                                enlargeStrategy:
                                    CenterPageEnlargeStrategy.scale,
                                onPageChanged: (index, reason) {
                                  setState(() {
                                    currentIndex = index;
                                  });
                                },
                              ),

                              items: List.generate(4, (index) => index)
                                  .map(
                                    (index) => AppImage(
                                      imgUrl:
                                          'https://picsum.photos/400/800?random=$index',
                                      fit: BoxFit.cover,
                                      height: 400,
                                      width: double.infinity,
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 260,
                          left: 0,
                          right: 0,
                          child: Row(
                            children: [
                              const Spacer(),
                              Container(
                                height: 23,
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(11.5),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    top: 3,
                                    bottom: 3,
                                    left: 5,
                                  ),
                                  child: Row(
                                    children: List.generate(4, (index) => index)
                                        .map(
                                          (e) => Padding(
                                            padding: const EdgeInsets.only(
                                              right: 5,
                                            ),
                                            child: Container(
                                              width: 8,
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: e == currentIndex
                                                    ? AppColors.black
                                                    : AppColors.lightGray
                                                          .withValues(
                                                            alpha: 0.25,
                                                          ),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),
                              const Spacer(),
                            ],
                          ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          top: 300,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: gradient.colors,
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(60),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                const SizedBox(height: 20),
                                Row(
                                  children: <Widget>[
                                    const SizedBox(width: 20),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: <Widget>[
                                          Text(
                                            'Dave, 24',
                                            style: TextStyle(
                                              color: AppColors.white,
                                              fontFamily: AppFonts.raleway,
                                              fontSize: 25,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            'Los Angeles, CA  1.77cm',
                                            style: TextStyle(
                                              color: AppColors.white,
                                              fontFamily: AppFonts.raleway,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    AppCircleIconButton(
                                      title: '',
                                      onTap: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                widget.userId != null
                                                ? ChatPage()
                                                : ProfileInfoPage(),
                                          ),
                                        );
                                      },
                                      icon:
                                          (widget.userId != null
                                                  ? AppAssets.images.icMsg
                                                  : AppAssets.images.icEdit)
                                              .image(
                                                height: 20,
                                                width: 20,
                                                color: AppColors.white,
                                              ),
                                      backgroundColor: AppColors.black
                                          .withValues(alpha: 0.2),
                                      iconSize: 50,
                                    ),
                                    const SizedBox(width: 20),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 15,
                                    horizontal: 20,
                                  ),
                                  child: Divider(
                                    color: AppColors.white.withValues(
                                      alpha: 0.3,
                                    ),
                                    height: 1,
                                    thickness: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: gradient.colors,
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'I’m a 24-year-old guy living in Los Angeles, CA. I’m looking for a girl who is 18-24 years old and lives in Los Angeles, CA. I’m a 24-year-old guy living in Los Angeles, CA. I’m looking for a girl who is 18-24 years old and lives in Los Angeles, CA.I’m a 24-year-old guy living in Los Angeles, CA. I’m looking for a girl who is 18-24 years old and lives in Los Angeles, CA.',
                            style: TextStyle(
                              color: AppColors.white,
                              fontFamily: AppFonts.raleway,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                SliverSafeArea(
                  top: false,
                  sliver: SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: gradient.colors,
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.black,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(60),
                          ),
                        ),
                        child: Column(
                          children: <Widget>[
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: SizedBox(
                                height: 163,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  itemBuilder:
                                      (
                                        BuildContext context,
                                        int index,
                                      ) => Container(
                                        width: 114,
                                        decoration: BoxDecoration(
                                          color: AppColors.pink.withValues(
                                            alpha: 0.9,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          image: DecorationImage(
                                            image: AssetImage(
                                              AppAssets.images.bgAnimals.path,
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: <Widget>[
                                            Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Text(
                                                'About',
                                                style: TextStyle(
                                                  color: AppColors.white,
                                                  fontFamily: AppFonts.raleway,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  separatorBuilder:
                                      (BuildContext context, int index) =>
                                          const SizedBox(width: 5),
                                  itemCount: 10,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
