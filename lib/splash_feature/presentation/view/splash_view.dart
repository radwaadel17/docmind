import 'package:docmind/splash_feature/presentation/widgets/splash_view_body.dart';
import 'package:docmind/core/utlis/app_colors.dart';
import 'package:flutter/material.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: SpalshViewBody(),
    );
  }
}