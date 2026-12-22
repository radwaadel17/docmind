import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/home/presentation/widgets/home_view_body.dart';
import 'package:flutter/material.dart';

class HomeFilterChips extends StatelessWidget {
  const HomeFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onChanged,
  });

  final HomeFilter selectedFilter;
  final ValueChanged<HomeFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    const items = [
      (HomeFilter.all, 'All'),
      (HomeFilter.ready, 'Ready'),
      (HomeFilter.processing, 'Processing'),
    ];
    return Row(
      children: items.map((entry) {
        final isSelected = entry.$1 == selectedFilter;
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: GestureDetector(
            onTap: () => onChanged(entry.$1),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Text(
                entry.$2,
                style: AppTextStyles.textStyle14SemiBold(context).copyWith(
                  color: isSelected ? AppColors.surface : AppColors.ink,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
