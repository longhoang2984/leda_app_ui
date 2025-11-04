import 'package:flutter/material.dart';
import 'package:leda_app/gen/colors.gen.dart';

const Gradient gradient = LinearGradient(
  colors: <Color>[
    AppColors.main,
    AppColors.subMain,
    AppColors.subSecondary,
    AppColors.secondary,
  ],
  begin: Alignment.bottomLeft,
  end: Alignment.topRight,
);
