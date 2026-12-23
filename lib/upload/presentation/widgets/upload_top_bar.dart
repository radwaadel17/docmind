import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/core/utlis/widgets/back_button_row.dart';
import 'package:docmind/upload/presentation/views/upload_view.dart';
import 'package:flutter/material.dart';

class UploadTopBar extends StatelessWidget {
  const UploadTopBar({super.key,  required this.uploadStage});
  final UploadStage uploadStage ; 
   String get selectText{
   switch (uploadStage) {
     case UploadStage.processing:
     return 'Processing' ;
     case UploadStage.uploading : 
     return 'uploading' ; 
     case UploadStage.success :
     return 'upload' ;
     case UploadStage.error : 
     return 'Error'  ;
     case UploadStage.fileSelected : 
     return 'upload' ;
   }  
}
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
           BackButtonRow(),
           SizedBox(width: 15,) ,
           Text(
            selectText ,
            style: AppTextStyles.textStyle16SemiBold(context).copyWith(color: AppColors.ink),)
      ],
    );
  }
}
