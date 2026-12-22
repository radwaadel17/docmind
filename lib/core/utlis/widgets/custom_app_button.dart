import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onGetStarted, required this.buttonText, required this.buttonColor});

  final VoidCallback? onGetStarted;
  final String buttonText ;
  final Color buttonColor ; 

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8 , vertical: 4),
      child: SizedBox(
        height: 54,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onGetStarted ?? () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: AppColors.surface,
            elevation: 0,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            buttonText,
            style: buttonColor == AppColors.primary ? AppTextStyles.textStyle14SemiBold(context).copyWith(color: AppColors.surface) : AppTextStyles.textStyle14SemiBold(context).copyWith(color: AppColors.muted),
          ),
        ),
      ),
    );
  }
}