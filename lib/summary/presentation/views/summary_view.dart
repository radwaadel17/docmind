import 'package:docmind/summary/presentation/widgets/summary_view_body.dart';
import 'package:flutter/material.dart';

class SummaryView extends StatelessWidget {
  const SummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SummaryViewBody(),
    );
  }
}