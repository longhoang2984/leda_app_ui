import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/pages/base_additional_page.dart';
import 'package:leda_app/commons/widgets/app_check_button.dart';
import 'package:leda_app/commons/widgets/app_textfield.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseAdditionalPage(
      appBarTitle: LocaleKeys.reset_password.tr(),
      iconPath: AppAssets.images.icLock.path,

      title: LocaleKeys.reset_password.tr(),
      description: LocaleKeys.enter_new_password_to_reset.tr(),
      showAppBar: true,
      body: Column(
        children: [
          AppTextField(
            hintText: LocaleKeys.enter_new_password.tr(),
            inputType: TextInputType.text,
            isPassword: true,
          ),
          const SizedBox(height: 10),
          AppTextField(
            hintText: LocaleKeys.confirm_new_password.tr(),
            inputType: TextInputType.text,
            isPassword: true,
          ),
        ],
      ),
      actionButton: AppCheckButton(
        onTap: () {},
        height: 40,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
