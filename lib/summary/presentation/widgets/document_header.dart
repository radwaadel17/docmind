import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/summary/presentation/views/summary_view.dart';
import 'package:docmind/summary/presentation/widgets/summary_badge.dart';
import 'package:flutter/material.dart';

class DocumentHeader extends StatelessWidget {
  const DocumentHeader({
    super.key , 
    required this.title,
    required this.meta,
    required this.status,
  });

  final String title;
  final String meta;
  final SummaryStatus status;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.textStyle28Bold(context).copyWith(
                  color: AppColors.textPrimary,
                  height: 1.15,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            const SizedBox(width: 12),
            SummaryBadge(status: status,)
          ],
        ),
        const SizedBox(height: 8),
        Text(
          meta,
          style: AppTextStyles.textStyle13Regular(context).copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}