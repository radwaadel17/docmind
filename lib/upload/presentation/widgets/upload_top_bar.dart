import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/core/utlis/widgets/back_button_row.dart';
import 'package:flutter/material.dart';

class UploadTopBar extends StatelessWidget {
  const UploadTopBar({super.key, required this.txt});
  final String txt ; 

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
           BackButtonRow(),
           SizedBox(width: 15,) ,
           Text(txt , style: AppTextStyles.textStyle16SemiBold(context).copyWith(color: AppColors.ink),)
      ],
    );
  }
}
