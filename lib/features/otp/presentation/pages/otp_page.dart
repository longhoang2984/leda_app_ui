import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:leda_app/commons/pages/base_additional_page.dart';
import 'package:leda_app/commons/widgets/app_check_button.dart';
import 'package:leda_app/commons/widgets/app_icon_button.dart';
import 'package:leda_app/features/reset_password/presentation/pages/reset_password_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class OtpPage extends StatelessWidget {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseAdditionalPage(
      appBarTitle: LocaleKeys.verify_otp.tr(),
      iconPath: AppAssets.images.icOtp.path,
      title: LocaleKeys.we_sent_a_code.tr(),
      description: LocaleKeys.enter_code_to_reset.tr(),
      showAppBar: true,
      body: SizedBox(
        height: 40,
        child: OtpTextField(
          numberOfFields: 6,
          showFieldAsBox: true,
          showCursor: true,
          fieldWidth: 40,
          borderWidth: 0,
          contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          borderRadius: BorderRadius.circular(20),
          borderColor: AppColors.white.withValues(alpha: 0.1),
          focusedBorderColor: AppColors.white,
          cursorColor: AppColors.white,
          filled: true,
          autoFocus: true,
          alignment: Alignment.center,
          fillColor: AppColors.white.withValues(alpha: 0.1),
          textStyle: TextStyle(
            color: AppColors.white,
            fontFamily: AppFonts.raleway,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      actionButton: AppCheckButton(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ResetPasswordPage()),
          );
        },
        height: 40,
        borderRadius: BorderRadius.circular(10),
      ),
      subActionButton: AppIconButton(
        title: LocaleKeys.resend.tr(),
        iconPath: AppAssets.images.icResend.path,
        onTap: () {},
      ),
    );
  }
}
