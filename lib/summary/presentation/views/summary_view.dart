import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/assets.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:docmind/summary/presentation/widgets/summary_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
enum SummaryStatus {
  loading,
  success,
  failure,
}
class SummaryView extends StatelessWidget {
  const SummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16 , vertical: 16 ) ,         child: Row(
          children: [
            Expanded(
              flex: 5,
              child: CustomButton(onPressed: (){}, buttonText: 'Ask this document', buttonColor: AppColors.primary)),
            Expanded(
              child: Container(
                height: 54,
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(14),
                   color: AppColors.secondary,
                   
                   
                 ),
                 child: Center(
                   child: SvgPicture.asset(Assets.assetsIconsChat,
                   height: 24,
                   width: 24,
                   ),
                 ),
                
              ),
            )
          ],
        ),
      ),
      body: SummaryViewBody(status: SummaryStatus.success,),
    );
  }
}