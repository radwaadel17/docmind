import 'package:docmind/core/utlis/layouts/size_config.dart';
import 'package:flutter/material.dart';

class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({
    super.key,
    required this.mobileLayout,
    required this.tabletLayout,
    required this.bigTabletLayout,

  });
  final WidgetBuilder mobileLayout, tabletLayout , bigTabletLayout;
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth < SizeConfig.mobile) {
          return mobileLayout(context);
        } else if (constraints.maxWidth < SizeConfig.tablet) {
          return tabletLayout(context);
        } 
        else {
          return bigTabletLayout(context);
        }
      },
    );
  }
}