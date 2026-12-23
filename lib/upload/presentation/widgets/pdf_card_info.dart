import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/assets.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/home/models/document_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PdfCardInfo extends StatefulWidget {
  const PdfCardInfo({super.key, required this.item, this.onTap});

  final DocumentItem item;
  final VoidCallback? onTap;

  @override
  State<PdfCardInfo> createState() => _PdfCardInfoState();
}

class _PdfCardInfoState extends State<PdfCardInfo> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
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
              child: SvgPicture.asset(
                Assets.assetsIconsFile,
                width: 22,
                height: 22,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.textStyle16SemiBold(
                      context,
                    ).copyWith(color: AppColors.ink),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.item.typeLabel} · ${widget.item.sizeLabel} · ${widget.item.numberOfPages}',
                    style: AppTextStyles.textStyle15Regular(context),
                  ),
                  if (widget.item.status == DocumentStatus.processing) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: widget.item.progress,
                        minHeight: 4,
                        backgroundColor: AppColors.border,
                        valueColor: const AlwaysStoppedAnimation(
                          AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
