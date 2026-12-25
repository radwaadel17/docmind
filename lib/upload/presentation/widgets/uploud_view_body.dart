import 'package:docmind/core/utlis/constants.dart';
import 'package:docmind/core/utlis/routes_name.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/home/models/document_model.dart';
import 'package:docmind/upload/presentation/views/upload_view.dart';
import 'package:docmind/upload/presentation/widgets/file_error_banner.dart';
import 'package:docmind/upload/presentation/widgets/pdf_card_info.dart';
import 'package:docmind/upload/presentation/widgets/upload_progress_card.dart';
import 'package:docmind/upload/presentation/widgets/upload_top_bar.dart';
import 'package:docmind/upload/presentation/widgets/what_happens_next_card.dart';
import 'package:flutter/material.dart';

class UploadViewBody extends StatefulWidget {
  const UploadViewBody({super.key, required this.uploadStage});
  final UploadStage uploadStage;
  @override
  State<UploadViewBody> createState() => _UploadViewBodyState();
}

class _UploadViewBodyState extends State<UploadViewBody> {
  final DocumentItem item = DocumentItem(
    id: '5',
    title: 'Annual_report_2026',
    typeLabel: 'PDF',
    sizeLabel: '4.2M',
    dateLabel: '25/11/2026',
    status: DocumentStatus.processing,
    numberOfPages: 62,
    progress: 0.2,
  );
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: edgeInsets,
          child: Column(
            children: [
              UploadTopBar(uploadStage: widget.uploadStage), //Cubit handle
              SizedBox(height: 40),
              GestureDetector(
                onTap: (){
                  Navigator.pushNamed(context, RoutesName.summaryScreen);
                },
                child: PdfCardInfo(item: item)),
              SizedBox(height: 20),
              widget.uploadStage != UploadStage.fileSelected
                  ? SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        // cubit handle
                        'DocuMind will read all ${item.numberOfPages} and build a summary with key takeways it takes about 20 seconds',
                        style: AppTextStyles.textStyle15Regular(context),
                      ),
                    ),
              widget.uploadStage == UploadStage.error ? FileErrorBanner(title: 'We could not read this file', message: 'The PDF looks password-protected or damaged. Unlock it and try again, or pick another file.') : SizedBox.shrink(),
              widget.uploadStage == UploadStage.uploading ||
                      widget.uploadStage == UploadStage.processing
                  ? UploadProgressCard(
                      title: 'uploading...',
                      progress: item.progress ?? 0.0,
                      leftCaption: 'leftCaption',
                      rightCaption: 'rightCaption',
                    )
                  : SizedBox.shrink(),
              SizedBox(height: 20),
              WhatHappensNextCard(
                totalPages: item.numberOfPages,
                uploadStage: widget.uploadStage,
              ), // cubit handle
            ],
          ),
        ),
      ),
    );
  }
}
