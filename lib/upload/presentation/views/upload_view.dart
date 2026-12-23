import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:docmind/upload/presentation/widgets/uploud_view_body.dart';
import 'package:flutter/material.dart';

class UploadView extends StatelessWidget {
  const UploadView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min ,
        children: [

          CustomButton(onPressed: (){}, buttonText: 'Upload and summraise', buttonColor: AppColors.primary) ,
          SizedBox(height: 5,) ,
          CustomButton(onPressed: (){}, buttonText: 'Choose a different file', buttonColor: AppColors.secondary) , 
          SizedBox(height: 15,) ,
        ],
      ),
      body: UploadViewBody(),
    );
  }
}