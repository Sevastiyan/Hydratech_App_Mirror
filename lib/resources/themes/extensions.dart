import 'package:flex_sense/resources/themes/colors.dart';
import 'package:flex_sense/resources/themes/styles.dart';
import 'package:flex_sense/resources/themes/themes.dart';
import 'package:flex_sense/resources/themes/typography.dart';
import 'package:flutter/material.dart';


extension ThemeDataExtension on BuildContext {
  AppTheme get appTheme => Theme.of(this).extension<AppTheme>() ?? AppTheme.defaultTheme;

  AppTypography get typographies => appTheme.typographies;

  AppColors get colors => appTheme.colors;

  AppStyles get styles => appTheme.styles;
}
