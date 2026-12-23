import 'package:docmind/core/utlis/constants.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/home/models/document_model.dart';
import 'package:docmind/upload/presentation/widgets/pdf_card_info.dart';
import 'package:docmind/upload/presentation/widgets/upload_top_bar.dart';
import 'package:docmind/upload/presentation/widgets/what_happens_next_card.dart';
import 'package:flutter/material.dart';

class UploadViewBody extends StatefulWidget {
  const UploadViewBody({super.key});

  @override
  State<UploadViewBody> createState() => _UploadViewBodyState();
}

class _UploadViewBodyState extends State<UploadViewBody> {
  final DocumentItem item = DocumentItem(
    id: '5',
    title: 'Annual_report_2026',
    typeLabel: 'PDF',
    sizeLabel: '4.2',
    dateLabel: '25 March',
    status: DocumentStatus.ready,
    numberOfPages: 62,
  );
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: edgeInsets,
          child: Column(
            children: [
              UploadTopBar(txt: 'Upload PDF'),
              SizedBox(height: 40),
              PdfCardInfo(item: item),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'DocuMind will read all ${item.numberOfPages} and build a summary with key takeways it takes about 20 seconds',
                  style: AppTextStyles.textStyle15Regular(context),
                ),
              ),
              SizedBox(height: 20),
              WhatHappensNextCard(totalPages: item.numberOfPages),
            ],
          ),
        ),
      ),
    );
  }
}
