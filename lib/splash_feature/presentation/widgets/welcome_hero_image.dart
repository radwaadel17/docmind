import 'package:docmind/utlis/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shadex/shadex.dart';

class WelcomeHeroImage extends StatelessWidget {
  const WelcomeHeroImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Shadex(
          shadowColor: const Color(0x1A101828).withOpacity(0.09),
          shadowBlurRadius: 20,
          shadowOffset: const Offset(0, 14),
          child: SvgPicture.asset(Assets.assetsIllustrationsWelcomeHero)),
      ),
    );
  }
}