import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/pages/base_additional_page.dart';
import 'package:leda_app/commons/widgets/app_check_button.dart';
import 'package:leda_app/commons/widgets/app_textfield.dart';
import 'package:leda_app/features/otp/presentation/pages/otp_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseAdditionalPage(
      appBarTitle: LocaleKeys.forgot_password.tr().replaceAll('?', ''),
      iconPath: AppAssets.images.icForgotPw.path,
      title: LocaleKeys.forgot_password.tr(),
      description: LocaleKeys.enter_email_to_reset.tr(),
      showAppBar: true,
      body: AppTextField(
        hintText: LocaleKeys.email.tr(),
        inputType: TextInputType.emailAddress,
      ),
      actionButton: AppCheckButton(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => OtpPage()),
          );
        },
        height: 40,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
