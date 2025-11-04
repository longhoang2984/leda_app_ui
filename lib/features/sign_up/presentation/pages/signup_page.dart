import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_check_button.dart';

import 'package:leda_app/commons/widgets/app_textfield.dart';
import 'package:leda_app/features/gender_selection/presentation/pages/gender_selection_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';
import 'package:styled_text/styled_text.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: AppAssets.images.icArrowLeft.image(
            height: 12,
            width: 12,
            color: AppColors.white,
          ),
        ),
        title: Text(
          LocaleKeys.signup.tr(),
          style: TextStyle(
            color: AppColors.white,
            fontFamily: AppFonts.raleway,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(gradient: gradient),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Stack(
                children: [
                  _body(context),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Center(
                            child: SizedBox(
                              height: 20,
                              width: 20,
                              child: AppAssets.images.icSignup.image(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 40),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.10),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(60),
              topRight: Radius.circular(60),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  LocaleKeys.signup.tr(),
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: AppFonts.keyline,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppTextField(
                  hintText: LocaleKeys.full_name.tr(),
                  inputType: TextInputType.text,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppTextField(
                  hintText: LocaleKeys.email.tr(),
                  inputType: TextInputType.emailAddress,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppTextField(
                  hintText: LocaleKeys.password.tr(),
                  inputType: TextInputType.text,
                  isPassword: true,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 40,
                width: MediaQuery.of(context).size.width,
                child: Row(
                  children: [
                    const SizedBox(width: 20),
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: CountryCodePicker(
                          padding: EdgeInsets.zero,
                          initialSelection: 'EN',
                          favorite: ['US', 'VN', 'TH'],
                          showCountryOnly: true,
                          showOnlyCountryWhenClosed: false,
                          showFlag: false,
                          showFlagDialog: true,
                          textStyle: TextStyle(
                            color: AppColors.white,
                            fontFamily: AppFonts.raleway,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                          onChanged: (country) {},
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: AppTextField(
                        hintText: LocaleKeys.phone_number.tr(),
                        inputType: TextInputType.phone,
                      ),
                    ),

                    const SizedBox(width: 20),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Checkbox(
                      value: true,
                      shape: CircleBorder(),
                      activeColor: AppColors.white,
                      checkColor: AppColors.subMain,
                      fillColor: WidgetStateProperty.all(
                        AppColors.white.withValues(alpha: 0.25),
                      ),
                      splashRadius: 0,
                      side: BorderSide.none,
                      onChanged: (value) {},
                    ),

                    StyledText(
                      text: LocaleKeys.agree_to_terms.tr(),
                      style: TextStyle(
                        color: AppColors.white,
                        fontFamily: AppFonts.raleway,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                      tags: <String, StyledTextTagBase>{
                        'u': StyledTextActionTag(
                          (text, attributes) {},
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 13,
                            fontFamily: AppFonts.raleway,
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.underline,
                            decorationStyle: TextDecorationStyle.solid,
                            decorationColor: AppColors.white,
                            decorationThickness: 1,
                          ),
                        ),
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              AppCheckButton(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GenderSelectionPage(),
                    ),
                  );
                },
                height: 60,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(60),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
