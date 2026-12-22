import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/assets.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:flutter/material.dart';

class SocialAuthSection extends StatelessWidget {
  const SocialAuthSection({
    super.key,
    required this.onGoogleTap,
    this.googleIcon,
  });

  final VoidCallback onGoogleTap;
  final Widget? googleIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider(color: AppColors.border)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text('or', style: AppTextStyles.textStyle13Regular(context)),
            ),
            const Expanded(child: Divider(color: AppColors.border)),
          ],
        ),
        const SizedBox(height: 18),
         CustomButton(
          prefixIcon: Assets.assetsIconsGoogle,
          buttonText: 'Continue with Google',
          buttonColor: AppColors.surface,
          onGetStarted: onGoogleTap,
         ),
      ],
    );
  }
}
