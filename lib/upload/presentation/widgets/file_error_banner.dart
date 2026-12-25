import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';

class FileErrorBanner extends StatelessWidget {
  const FileErrorBanner({
    super.key,
    required this.title,
    required this.message,
    this.onTap,
  });

  final String title;
  final String message;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {


    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.borderColor, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.iconTileColor,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child:  Text(
              '!',
              style: AppTextStyles.textStyle15Regular(context).copyWith(color: Colors.red) ,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: AppTextStyles.textStyle16SemiBold(context).copyWith(color: Color(0xFFD93025))
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  style: AppTextStyles.textStyle14Regular(context).copyWith(color: Color(0xFFD93025))
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: content,
      ),
    );
  }
}
