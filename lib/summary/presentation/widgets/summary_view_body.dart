import 'package:docmind/core/utlis/constants.dart';
import 'package:flutter/material.dart';

class SummaryViewBody extends StatelessWidget {
  const SummaryViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: edgeInsets,
      child: CustomScrollView(
        slivers: [],
      ),
    ) ;
  }
}