import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/constants.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({
    super.key,
    required this.userName,
    required this.searchIconSvg ,  // اربطيها بـ Assets.assetsIconsSearch
    this.onSearchTap,
    this.onProfileTap,
  });

  final String userName;
  final String searchIconSvg;
  final VoidCallback? onSearchTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: edgeInsets,
      sliver: SliverToBoxAdapter(
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.description_outlined, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Text('DocuMind', style: AppTextStyles.textStyle16SemiBold(context).copyWith(color: AppColors.ink)),
            const Spacer(),
            _CircleIconButton(
              onTap: onSearchTap,
              child: searchIconSvg.isNotEmpty
                  ? SvgPicture.asset(searchIconSvg, width: 20, height: 20)
                  : const Icon(Icons.search, size: 20, color: AppColors.ink),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: onProfileTap,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.border.withOpacity(0.55),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  userName,
                  style: AppTextStyles.textStyle13SemiBold(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
