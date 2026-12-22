import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:flutter/material.dart';

class EmptyDocumentsSection extends StatelessWidget {
  const EmptyDocumentsSection({
    super.key,
    this.uploadIconSvg = '', // اربطيها بـ Assets.assetsIconsUpload
    this.onUploadTap,
  });

  final String uploadIconSvg;
  final VoidCallback? onUploadTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.auto_awesome,
                  color: AppColors.primary,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'No documents yet',
                style: AppTextStyles.textStyle20SemiBold(context),
              ),
              const SizedBox(height: 8),
              Text(
                'Upload a PDF and DocuMind will summarise it, answer your questions, and show you the pages it used.',
                textAlign: TextAlign.center,
                style: AppTextStyles.textStyle14Regular(context),
              ),
              const SizedBox(height: 20),
              CustomButton(
                buttonText: 'Upload PDF',
                buttonColor: AppColors.primary,
                prefixIcon: uploadIconSvg.isNotEmpty ? uploadIconSvg : null,
                onPressed: onUploadTap ?? () {},
              ),
              const SizedBox(height: 12),
              Text(
                'PDF · up to 100 MB',
                style: AppTextStyles.textStyle13Regular(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text('How it works', style: AppTextStyles.textStyle16SemiBold(context).copyWith(color: AppColors.primary)),
        const SizedBox(height: 12),
        const _HowItWorksStep(
          number: '1',
          title: 'Upload a PDF',
          subtitle: 'Reports, papers, contracts, anything.',
        ),
        const _HowItWorksStep(
          number: '2',
          title: 'Get a summary',
          subtitle: 'Key points in a page or two, not fifty.',
        ),
        const _HowItWorksStep(
          number: '3',
          title: 'Ask questions',
          subtitle: 'Every answer cites the page it came from.',
        ),
      ],
    );
  }
}

class _HowItWorksStep extends StatelessWidget {
  const _HowItWorksStep({
    required this.number,
    required this.title,
    required this.subtitle,
  });

  final String number;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.border.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(number, style: AppTextStyles.textStyle13SemiBold(context)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.textStyle15SemiBold(context)),
                Text(subtitle, style: AppTextStyles.textStyle13Regular(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
