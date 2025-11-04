import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_image.dart';
import 'package:leda_app/commons/widgets/header_navigation.dart';
import 'package:leda_app/features/chat/presentation/pages/chat_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class MatchesPage extends StatelessWidget {
  const MatchesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      extendBodyBehindAppBar: true,
      extendBody: true,

      body: NestedScrollView(
        floatHeaderSlivers: true,
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            SliverAppBar(
              backgroundColor: AppColors.black,
              elevation: 1,
              scrolledUnderElevation: 0,
              centerTitle: true,
              floating: true,
              snap: true,
              pinned: true,
              title: AppHeaderNavigation(
                title: 'Matches',
                topNotch: MediaQuery.of(context).padding.top,
              ),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(60),
                child: Container(
                  height: 60,
                  color: AppColors.black,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: SizedBox(
                                height: 12,
                                width: 12,
                                child: AppAssets.images.icSearch.image(
                                  height: 12,
                                  width: 12,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                            prefixIconConstraints: BoxConstraints(
                              minWidth: 12,
                              minHeight: 12,
                              maxWidth: 17,
                              maxHeight: 12,
                            ),
                            hintText: LocaleKeys.search_for.tr(),
                            hintStyle: TextStyle(
                              color: AppColors.white.withValues(alpha: 0.5),
                              fontFamily: AppFonts.raleway,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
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
                        onTap: () {},
                        child: SizedBox(
                          height: 40,
                          child: Center(
                            child: AppAssets.images.icFilter.image(
                              height: 20,
                              width: 20,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ];
        },
        body: Container(
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.only(topRight: Radius.circular(60)),
          ),
          child: ListView.separated(
            itemCount: 10,
            physics: const ClampingScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ChatPage()),
                  );
                },
                child: SizedBox(
                  child: Row(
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
                                  imgUrl:
                                      'https://picsum.photos/200?random=$index',
                                  fit: BoxFit.cover,
                                  height: 50,
                                  width: 50,
                                  boxShape: BoxShape.circle,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: CircleAvatar(
                                radius: 10,
                                backgroundColor: AppColors.pink,
                                child: CircleAvatar(
                                  radius: 7,
                                  backgroundColor: AppColors.white,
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
                            Text(
                              'John Doe',
                              style: TextStyle(
                                color: AppColors.white,
                                fontFamily: AppFonts.raleway,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'How are you?',
                              style: TextStyle(
                                color: AppColors.white,
                                fontFamily: AppFonts.raleway,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '20m ago',
                        style: TextStyle(
                          color: AppColors.white,
                          fontFamily: AppFonts.raleway,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 20),
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(
                height: 20,
                child: Padding(
                  padding: EdgeInsets.only(left: 90, right: 20),
                  child: Divider(color: AppColors.white.withValues(alpha: 0.6)),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
