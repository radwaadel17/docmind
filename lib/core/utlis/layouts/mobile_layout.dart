import 'package:docmind/core/utlis/routes_name.dart';
import 'package:docmind/splash_feature/presentation/widgets/spalsh_app_bar.dart';
import 'package:docmind/splash_feature/presentation/widgets/subtitle.dart';
import 'package:docmind/splash_feature/presentation/widgets/title.dart';
import 'package:docmind/splash_feature/presentation/widgets/welcome_hero_image.dart';
import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/splash_feature/presentation/widgets/privacy_note.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:flutter/material.dart';

class MobileLayout extends StatelessWidget {
  const MobileLayout({
    super.key,
    this.onSkip,
    this.onAlreadyHaveAccount,
  });
  final VoidCallback? onSkip;
  final VoidCallback? onAlreadyHaveAccount;
   void _onGetStarted(BuildContext context) {
    Navigator.pushReplacementNamed(context, RoutesName.registerScreen);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SplashAppBar(onSkip: onSkip, title: 'DocuMind', subtitle: 'Skip'),
            Spacer(),
            const WelcomeHeroImage(),
            Spacer(),
            const TitleSplash(),
            const SubTitle(),
            Spacer(),
            CustomButton(
              onPressed: () => _onGetStarted(context),
              buttonText: 'Get Started',
              buttonColor: AppColors.primary,
            ),
            CustomButton(
              buttonText: 'I already have an account',
              buttonColor: AppColors.surface, onPressed: () {  
                Navigator.pushNamed(context, RoutesName.loginScreen);
              },
            ),
            Spacer(),
            const PrivacyNote(),
            Spacer(),
          ],
        ),
      ),
    );
  }

}

