import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:docmind/upload/presentation/widgets/uploud_view_body.dart';
import 'package:flutter/material.dart';

enum UploadStage { fileSelected, uploading, processing, error, success }

class UploadView extends StatelessWidget {
  const UploadView({super.key});
  final UploadStage currentState = UploadStage.error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            currentState == UploadStage.uploading &&
                    currentState == UploadStage.processing
                ? SizedBox.shrink()
                : CustomButton(
                    onPressed: () {},
                    buttonText: currentState == UploadStage.error
                        ? 'Try Again'
                        : 'Upload and summraise',
                    buttonColor: AppColors.primary,
                  ), // i will disaapear this with cubit states
            SizedBox(height: 5),
            CustomButton(
              onPressed: () {},
              buttonText:
                  currentState == UploadStage.uploading &&
                      currentState == UploadStage.processing
                  ? 'Cancel Upload'
                  : 'Choose a different file',
              buttonColor: AppColors.secondary,
            ),
            SizedBox(height: 15),
          ],
        ),
      ),
      body: UploadViewBody(uploadStage: currentState,),
    );
  }
}
