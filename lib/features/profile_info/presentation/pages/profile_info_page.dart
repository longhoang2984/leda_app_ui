import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:insta_assets_picker/insta_assets_picker.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_circle_check_button.dart';
import 'package:leda_app/commons/widgets/app_textfield.dart';
import 'package:leda_app/features/camera/presentation/pages/camera_page.dart';
import 'package:leda_app/features/looking_for/presentation/pages/looking_for_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class ProfileInfoPage extends StatefulWidget {
  const ProfileInfoPage({super.key});

  @override
  State<ProfileInfoPage> createState() => _ProfileInfoPageState();
}

class _ProfileInfoPageState extends State<ProfileInfoPage> {
  List<AssetEntity> selectedPhotos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.black,
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          _appBar(context),
          SliverToBoxAdapter(
            child: Container(
              height: MediaQuery.of(context).size.height - 300,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.only(topRight: Radius.circular(60)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const SizedBox(height: 10),
                    Text(
                      LocaleKeys.info.tr(),
                      style: TextStyle(
                        color: AppColors.white,
                        fontFamily: AppFonts.raleway,
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 40,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: AppTextField(
                              hintText: LocaleKeys.nickname.tr(),
                              inputType: TextInputType.text,
                              isPassword: false,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 1,
                            child: AppTextField(
                              hintText: LocaleKeys.age.tr(),
                              inputType: TextInputType.number,
                              isPassword: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    AppTextField(
                      hintText: LocaleKeys.few_words_about_yourself.tr(),
                      inputType: TextInputType.text,
                      isPassword: false,
                      isMultiline: true,
                      maxLines: 5,
                      height: 100,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            hintText: LocaleKeys.height.tr(),
                            inputType: TextInputType.number,
                            isPassword: false,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: AppTextField(
                            hintText: LocaleKeys.weight.tr(),
                            inputType: TextInputType.number,
                            isPassword: false,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _appBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.black,
      surfaceTintColor: AppColors.black,
      scrolledUnderElevation: 0,
      elevation: 0,
      title: Text(
        LocaleKeys.profile_info.tr(),
        style: TextStyle(
          color: AppColors.white,
          fontFamily: AppFonts.raleway,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: AppAssets.images.icArrowLeft.image(
          height: 14,
          width: 14,
          color: AppColors.white,
        ),
      ),
      actions: [
        AppCircleCheckButton(
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => LookingForPage()));
          },
          height: 30,
          showGradient: true,
        ),
      ],
      actionsPadding: EdgeInsets.only(right: 16),
      pinned: true,
      expandedHeight: 320,
      flexibleSpace: FlexibleSpaceBar(
        background: SizedBox(
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Text(
                    LocaleKeys.add_photos.tr(),
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: AppFonts.raleway,
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: 170,
                  width: MediaQuery.of(context).size.width,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemBuilder: (BuildContext context, int index) {
                      if (index == 0) {
                        return GestureDetector(
                          onTap: () {
                            _openImagePicker(context);
                          },
                          child: Container(
                            height: 170,
                            width: 134,
                            decoration: BoxDecoration(
                              color: AppColors.darkGray,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: SizedBox(
                                height: 100,
                                width: 100,
                                child: Center(
                                  child: AppAssets.images.icAddPhoto.image(
                                    fit: BoxFit.contain,
                                    height: 40,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }

                      if (selectedPhotos.isNotEmpty) {
                        return FutureBuilder<File?>(
                          future: selectedPhotos[index - 1].file,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.done) {
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: ExtendedImage.file(
                                  snapshot.data!,
                                  fit: BoxFit.cover,
                                  height: 170,
                                  width: 134,
                                  shape: BoxShape.rectangle,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        );
                      }

                      return const SizedBox.shrink();
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(width: 10);
                    },
                    itemCount: selectedPhotos.length + 1,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openImagePicker(BuildContext context) {
    InstaAssetPicker.pickAssets(
      context,
      pickerConfig: InstaAssetPickerConfig(
        themeColor: AppColors.pink,
        closeOnComplete: true,
        specialItemPosition: SpecialItemPosition.prepend,
        specialItemBuilder: (context, path, length) {
          return GestureDetector(
            onTap: () async {
              final List<AssetEntity>? result = await Navigator.of(context)
                  .push(
                    MaterialPageRoute(builder: (context) => const CameraPage()),
                  );

              if (result != null && context.mounted) {
                Navigator.of(context).pop(result);
                setState(() {
                  selectedPhotos.addAll(result);
                });
              }
            },
            child: SizedBox(
              height: 100,
              width: 100,
              child: Center(
                child: AppAssets.images.icAddPhoto.image(
                  fit: BoxFit.contain,
                  height: 40,
                  color: AppColors.white,
                ),
              ),
            ),
          );
        },
        cropDelegate: InstaAssetCropDelegate(cropRatios: [4 / 5]),
      ),
      maxAssets: 1,
      onCompleted: (Stream<InstaAssetsExportDetails> stream) {
        stream.listen((details) {
          if (details.progress == 1.0 && details.selectedAssets.isNotEmpty) {
            setState(() {
              selectedPhotos.add(details.selectedAssets[0]);
            });
          }
        });
      },
    );
  }
}
