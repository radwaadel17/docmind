import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/summary/presentation/views/summary_view.dart';
import 'package:flutter/material.dart';

class SummaryBadge extends StatelessWidget {
  const SummaryBadge({
    super.key ,
    required this.status});

  final SummaryStatus status;

  @override
  Widget build(BuildContext context) {
    final isReady = status == SummaryStatus.success;
    final isFaluire = status == SummaryStatus.failure ;

    final bgColor = isReady
        ? const Color(0xFFE6F6EC)
        : AppColors.primary.withOpacity(0.10);
    final textColor = isReady ? const Color(0xFF15803D) : AppColors.primary;
    final label = isReady ? '• Ready' : isFaluire ? '• Faluire' : '• Loading...';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: AppTextStyles.textStyle13SemiBold(context).copyWith(color: textColor),
      ),
    );
  }
}
