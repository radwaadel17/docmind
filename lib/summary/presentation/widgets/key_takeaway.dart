import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class KeyTakeawaysSection extends StatelessWidget {
  const KeyTakeawaysSection({
    super.key  , 
    required this.isLoading,
    this.onViewAll,
  });

  final bool isLoading;
  final VoidCallback? onViewAll;

  static const _items = [
    (
      '1',
      'Revenue grew 18% year over year to \$4.2M, driven by subscription renewals.',
    ),
    (
      '2',
      'Cloud infrastructure spend rose 38%, the single largest cost increase.',
    ),
    (
      '3',
      'Churn improved to 2.1% from 3.4%, after the onboarding changes in Q2.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Key takeaways',
              style: AppTextStyles.textStyle15SemiBold(context).copyWith(
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            if (!isLoading)
              TextButton(
                onPressed: onViewAll,
                child: Text(
                  'View all',
                  style: AppTextStyles.textStyle13SemiBold(context).copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.borderColorSummary),
          ),
          child: Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                for (int i = 0; i < _items.length; i++) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Text(
                          _items[i].$1,
                          style: AppTextStyles.textStyle12Bold(context).copyWith(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _items[i].$2,
                          style: AppTextStyles.textStyle14Regular(context)
                              .copyWith(
                            height: 1.45,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (i != _items.length - 1) const SizedBox(height: 14),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}