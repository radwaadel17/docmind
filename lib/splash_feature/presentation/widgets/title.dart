
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';
class TitleSplash extends StatelessWidget {
  const TitleSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Understand any PDF in minutes.',
      style: AppTextStyles.textStyle29BoldW600(context),
    );
  }
}
