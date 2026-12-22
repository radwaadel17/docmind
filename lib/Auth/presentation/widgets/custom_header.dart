// ignore_for_file: deprecated_member_use

import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/assets.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key, required this.title, required this.subtitle});
  final String title ;
  final String subtitle ; 


  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(18),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              Assets.assetsIconsFile ,
              color: AppColors.surface,
              width: 32,
              height: 32,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: AppTextStyles.textStyle28Bold(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: AppTextStyles.textStyle15Regular(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
