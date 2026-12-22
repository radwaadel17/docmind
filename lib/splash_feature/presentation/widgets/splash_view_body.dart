import 'package:docmind/core/utlis/layouts/adaptive_layout.dart';
import 'package:docmind/core/utlis/layouts/big_size_layout.dart';
import 'package:docmind/core/utlis/layouts/mobile_layout.dart';
import 'package:docmind/core/utlis/layouts/tablet_layout.dart';
import 'package:flutter/material.dart';

class SpalshViewBody extends StatelessWidget {
  const SpalshViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(mobileLayout: (context) =>  MobileLayout(), tabletLayout: (context) => TabletLayout(), bigTabletLayout: (context)=> BigSizeLayout());
    
  }
}