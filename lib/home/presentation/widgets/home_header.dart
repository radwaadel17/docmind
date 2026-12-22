import 'package:docmind/core/utlis/constants.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/home/presentation/widgets/home_view_body.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.widget,
    required this.isEmpty,
    required this.readyCount,
    required this.processingCount,
  });

  final HomeViewBody widget;
  final bool isEmpty;
  final int readyCount;
  final int processingCount;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: edgeInsets,
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.greeting,
              style: AppTextStyles.textStyle28Bold(context),
            ),
            const SizedBox(height: 6),
            Text(
              isEmpty
                  ? 'Your workspace is ready.'
                  : '$readyCount ready to ask · $processingCount still processing',
              style: AppTextStyles.textStyle15Regular(context),
            ),
          ],
        ),
      ),
    );
  }
}