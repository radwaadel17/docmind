import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';

class BackgroundNotice extends StatelessWidget {
  const BackgroundNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 14,
          height: 14,
          child: CircularProgressIndicator(
            strokeWidth: 1.8,
            color: AppColors.primaryColor.withValues(alpha: 0.65),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'You can leave. We will notify you when the summary is ready.',
            style: AppTextStyles.textStyle13Regular(context).copyWith(
              fontSize: 13.5,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}