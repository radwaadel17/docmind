import 'package:docmind/core/utlis/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shadex/shadex.dart';

class WelcomeHeroImage extends StatefulWidget {
  const WelcomeHeroImage({
    super.key,
    this.floatDistance = 6.0,
    this.duration = const Duration(milliseconds: 800),
  });

  final double floatDistance;
  final Duration duration;

  @override
  State<WelcomeHeroImage> createState() => _WelcomeHeroImageState();
}

class _WelcomeHeroImageState extends State<WelcomeHeroImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curve;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);

    _curve = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: AnimatedBuilder(
          animation: _curve,
          builder: (context, child) {
            final t = _curve.value;
            final offsetY = -widget.floatDistance * t;
            return Transform.translate(
              offset: Offset(0, offsetY),
              child: Shadex(
                shadowColor: const Color(0x1A101828).withOpacity(0.1),
                shadowBlurRadius: 20 + (6 * t),
                shadowOffset: Offset(0, 25 + (6 * t)),
                child: child!,
              ),
            );
          },
          child: SvgPicture.asset(Assets.assetsIllustrationsWelcomeHero),
        ),
      ),
    );
  }
}
