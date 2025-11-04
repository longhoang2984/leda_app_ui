import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_check_button.dart';
import 'package:leda_app/commons/widgets/app_icon_button.dart';
import 'package:leda_app/commons/widgets/app_textfield.dart';
import 'package:leda_app/features/forgot_password/presentation/pages/forgot_password_page.dart';
import 'package:leda_app/features/home/presentation/pages/home_page.dart';
import 'package:leda_app/features/sign_up/presentation/pages/signup_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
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
          LocaleKeys.login.tr(),
          style: TextStyle(
            color: AppColors.white,
            fontFamily: AppFonts.raleway,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 2 + 60,
                    width: MediaQuery.of(context).size.width,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 40,
                          left: 0,
                          right: 0,
                          child: _body(context),
                        ),
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: _loginIcon(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Column(
                children: <Widget>[
                  AppIconButton(
                    title: LocaleKeys.forgot_password.tr(),
                    iconPath: AppAssets.images.icKey.path,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const ForgotPasswordPage(),
                        ),
                      );
                    },
                  ),
                  AppIconButton(
                    title: LocaleKeys.signup.tr(),
                    iconPath: AppAssets.images.icSignup.path,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const SignUpPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row _loginIcon() {
    return Row(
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
              child: AppAssets.images.icLogin.image(),
            ),
          ),
        ),
      ],
    );
  }

  Container _body(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(60),
          topRight: Radius.circular(60),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              LocaleKeys.login.tr(),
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
              hintText: LocaleKeys.email.tr(),
              inputType: TextInputType.emailAddress,
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AppTextField(
              hintText: LocaleKeys.password.tr(),
              isPassword: true,
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Checkbox(
                  value: false,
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
                Text(
                  LocaleKeys.remember_me.tr(),
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: AppFonts.raleway,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          AppCheckButton(
            onTap: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            },
            height: 60,
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(60)),
          ),
        ],
      ),
    );
  }
}
