import 'package:docmind/splash_feature/presentation/widgets/spalsh_app_bar.dart';
import 'package:docmind/utlis/app_colors.dart';
import 'package:docmind/utlis/assets.dart';
import 'package:docmind/utlis/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MobileLayout extends StatelessWidget {
  const MobileLayout({
    super.key,
    this.onSkip,
    this.onGetStarted,
    this.onAlreadyHaveAccount,
  });

  final VoidCallback? onSkip;
  final VoidCallback? onGetStarted;
  final VoidCallback? onAlreadyHaveAccount;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          SplashAppBar(onSkip: onSkip, title: 'DocuMind', subtitle: 'Skip'),

          const SizedBox(height: 16),
          const WelcomeHeroImage(),
          const SizedBox(height: 28),

          Text(
            'Understand any PDF\nin minutes.',
            style: AppTextStyles.textStyle32Bold(
              context,
            ).copyWith(height: 1.15, letterSpacing: -0.6),
          ),
          const SizedBox(height: 12),
          Text(
            'Upload a document and DocuMind gives you the summary, '
            'then answers your questions with the exact page it used.',
            style: AppTextStyles.textStyle15Regular(
              context,
            ).copyWith(height: 1.48),
          ),

          const SizedBox(height: 28),
          CustomButton(onGetStarted: onGetStarted),
          const SizedBox(height: 12),
          CustomButton(onGetStarted: onGetStarted),
          const SizedBox(height: 18),
          const PrivacyNote(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onGetStarted});

  final VoidCallback? onGetStarted;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: ElevatedButton(
        onPressed: onGetStarted ?? () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.surface,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          'Get Started',
          style: AppTextStyles.textStyle16SemiBold(context),
        ),
      ),
    );
  }
}

class WelcomeHeroImage extends StatelessWidget {
  const WelcomeHeroImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SvgPicture.asset(Assets.assetsIllustrationsWelcomeHero),
      ),
    );
  }
}

class PrivacyNote extends StatelessWidget {
  const PrivacyNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            Assets.assetsIconsLock,
            width: 14,
            height: 14,
            colorFilter: const ColorFilter.mode(
              Color(0xFF8491A3),
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              'PDF up to 100 MB · your files stay private',
              style: AppTextStyles.textStyle13Regular(
                context,
              ).copyWith(color: const Color(0xFF8491A3)),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
