import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';

class SubTitle extends StatelessWidget {
  const SubTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Upload a document and DocuMind gives you the summary, then answers your questions with the exact page it used.',
      style: AppTextStyles.textStyle14Regular(context),
    );
  }
}
