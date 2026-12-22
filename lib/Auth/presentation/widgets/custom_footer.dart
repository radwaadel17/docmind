import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({super.key, required this.onPressed, required this.title1, required this.title2});

  final VoidCallback onPressed;
  final String title1 ; 
  final String title2 ;

  @override
  Widget build(BuildContext context) {
    final baseStyle = AppTextStyles.textStyle14Regular(context);
    return Center(
      child: RichText(
        text: TextSpan(
          style: baseStyle,
          children: [
            TextSpan(text: '$title1 '),
            TextSpan(
              text: title2,
              style: baseStyle.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
              recognizer: TapGestureRecognizer()..onTap = onPressed,
            ),
          ],
        ),
      ),
    );
  }
}
