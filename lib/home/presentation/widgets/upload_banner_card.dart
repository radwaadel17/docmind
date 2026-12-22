import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UploadBannerCard extends StatelessWidget {
  const UploadBannerCard({
    super.key,
    this.uploadIconSvg = '', // اربطيها بـ Assets.assetsIconsUpload
    this.chevronIconSvg = '', // اربطيها بـ Assets.assetsIconsChevronRight
    this.onTap,
  });

  final String uploadIconSvg;
  final String chevronIconSvg;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.surface.withOpacity(0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: uploadIconSvg.isNotEmpty
                  ? SvgPicture.asset(
                      uploadIconSvg,
                      width: 22,
                      height: 22,
                      colorFilter: const ColorFilter.mode(
                        AppColors.surface,
                        BlendMode.srcIn,
                      ),
                    )
                  : const Icon(Icons.upload_outlined, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Upload PDF',
                    style: AppTextStyles.textStyle16SemiBold(context)
                        .copyWith(color: AppColors.surface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Choose a file from your device',
                    style: AppTextStyles.textStyle13Regular(context)
                        .copyWith(color: AppColors.surface.withOpacity(0.85)),
                  ),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.surface.withOpacity(0.18),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: chevronIconSvg.isNotEmpty
                  ? SvgPicture.asset(
                      chevronIconSvg,
                      width: 18,
                      height: 18,
                      colorFilter: const ColorFilter.mode(
                        AppColors.surface,
                        BlendMode.srcIn,
                      ),
                    )
                  : const Icon(Icons.chevron_right, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
