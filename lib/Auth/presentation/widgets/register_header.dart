// ignore_for_file: deprecated_member_use

import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/assets.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key, this.logoWidget});

  final Widget? logoWidget;

  @override
  Widget build(BuildContext context) {
    return Column(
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
          'Create your account',
          style: AppTextStyles.textStyle28Bold(context),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          'Free to start. Your files stay private.',
          style: AppTextStyles.textStyle15Regular(context),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
