import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key , 
    required this.isLoading,
    required this.sectionsCount,
    required this.currentPage,
    required this.totalPages,
    required this.progress,
  });

  final bool isLoading;
  final int sectionsCount;
  final int currentPage;
  final int totalPages;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColorSummary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Summary',
                style: AppTextStyles.textStyle15SemiBold(context).copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                isLoading
                    ? 'Reading page $currentPage of $totalPages'
                    : '$sectionsCount sections',
                style: isLoading
                    ? AppTextStyles.textStyle13SemiBold(context).copyWith(
                        color: AppColors.primaryColor,
                      )
                    : AppTextStyles.textStyle13Regular(context).copyWith(
                        color: AppColors.textSecondary,
                      ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (isLoading) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 5,
                backgroundColor: AppColors.secondary,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 16),
          ],
          Skeletonizer(
            enabled: isLoading,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Revenue reached \$4.2M, up 18% year over year, mostly from renewals. Gross margin held at 71%.',
                  style: AppTextStyles.textStyle15Regular(context).copyWith(
                    height: 1.55,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Costs grew faster than revenue: cloud up 38%, support headcount up 12%. Operating margin fell to 9% from 14%. The report flags infrastructure as the first item to fix.',
                  style: AppTextStyles.textStyle15Regular(context).copyWith(
                    height: 1.55,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (!isLoading) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '!',
                          style: AppTextStyles.textStyle13SemiBold(context)
                              .copyWith(color: AppColors.textSecondary),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'AI summary. Check the original page before you rely on a number.',
                            style: AppTextStyles.textStyle13Regular(context)
                                .copyWith(
                              fontSize: 12.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}