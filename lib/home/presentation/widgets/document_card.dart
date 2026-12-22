import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/assets.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/home/models/document_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DocumentCard extends StatelessWidget {
  const DocumentCard({
    super.key,
    required this.item,

    this.onTap,
  });

  final DocumentItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isProcessing = item.status == DocumentStatus.processing;
    final progressValue = (item.progress ?? 0).clamp(0.0, 1.0);
    final percentText = '${(progressValue * 100).round()}%';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.border.withOpacity(0.35),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: 
                   SvgPicture.asset(Assets.assetsIconsFile, width: 22, height: 22)
                  
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.textStyle16SemiBold(context).copyWith(color: AppColors.ink),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${item.typeLabel} · ${item.sizeLabel} · ${item.dateLabel}',
                    style: AppTextStyles.textStyle15Regular(context),
                  ),
                  if (isProcessing) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progressValue,
                        minHeight: 4,
                        backgroundColor: AppColors.border,
                        valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 10),
            _StatusBadge(
              status: item.status,
              percentText: percentText,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status, required this.percentText});

  final DocumentStatus status;
  final String percentText;

  @override
  Widget build(BuildContext context) {
    final isReady = status == DocumentStatus.ready;
    final bgColor = isReady
        ? const Color(0xFFE6F6EC)
        : AppColors.primary.withOpacity(0.10);
    final textColor = isReady ? const Color(0xFF15803D) : AppColors.primary;
    final label = isReady ? '• Ready' : percentText;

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
