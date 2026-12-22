import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/layouts/size_config.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();

  /// Display (32 / Bold / #101828)
  static TextStyle textStyle32Bold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 32),
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      fontFamily: 'Inter'
    );
  }

  /// H1 (28 / Bold / #101828)
  static TextStyle textStyle28Bold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 28),
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      fontFamily: 'Inter'
    );
  }
  static TextStyle textStyle29BoldW600(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 29),
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
      fontFamily: 'Inter'
    );
  }
   static TextStyle textStyle24Bold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 24),
      fontWeight: FontWeight.w700,
      color: AppColors.ink,fontFamily: 'Inter'
    );
  }

  /// H2 (20 / SemiBold / #101828)
  static TextStyle textStyle20SemiBold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 20),
      fontWeight: FontWeight.w600,
      color: AppColors.ink,fontFamily: 'Inter'
    );
  }

  /// Body (15 / Regular / #475467)
  static TextStyle textStyle15Regular(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 15),
      fontWeight: FontWeight.w400,
      color: const Color(0xFF475467),fontFamily: 'Inter'
    );
  }

  /// Body Strong (15 / SemiBold / #101828)
  static TextStyle textStyle15SemiBold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 15),
      fontWeight: FontWeight.w600,
      color: AppColors.ink,fontFamily: 'Inter'
    );
  }

  /// Meta (13 / Regular / #667085)
  static TextStyle textStyle13Regular(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 13),
      fontWeight: FontWeight.w400,
      color: AppColors.muted,fontFamily: 'Inter'
    );
  }
  static TextStyle textStyle14Regular(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 14),
      fontWeight: FontWeight.w400,
      color: AppColors.muted,fontFamily: 'Inter'
    );
  }
  static TextStyle textStyle11Regular(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 11),
      fontWeight: FontWeight.w400,
      color: AppColors.muted,fontFamily: 'Inter'
    );
  }

  /// Overline (12 / Bold / #667085)
  static TextStyle textStyle12Bold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 12),
      fontWeight: FontWeight.w700,
      color: AppColors.muted,fontFamily: 'Inter'
    );
  }

  /// Button (16 / SemiBold / #FFFFFF)
  static TextStyle textStyle16SemiBold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 16),
      fontWeight: FontWeight.w600,
      color: AppColors.surface,fontFamily: 'Inter'
    );
  }
    static TextStyle textStyle14SemiBold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 14),
      fontWeight: FontWeight.w600,
      color: AppColors.surface,fontFamily: 'Inter'
    );
  }

  /// Chip (13 / SemiBold / #4F46E5)
  static TextStyle textStyle13SemiBold(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 13),
      fontWeight: FontWeight.w600,
      color: AppColors.primary,fontFamily: 'Inter'
    );
  }
  
}



double getResponsiveFontSize(context, {required double fontSize}) {
  double scaleFactor = getScaleFactor(context);
  double responsiveFontSize = fontSize * scaleFactor;
  double lowerLimit = fontSize * .8;
  double upperLimit = fontSize * 1;
  return responsiveFontSize.clamp(lowerLimit, upperLimit);
}

double getScaleFactor(context) {
  SizeConfig.init(context);
  double width = SizeConfig.screenWidth;
  if (width < SizeConfig.tablet) {
    return width / 400;
  } else if (width < SizeConfig.tablet) {
    return width / 800;
  } else {
    return width / 1100;
  }
}
