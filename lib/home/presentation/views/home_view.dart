import 'package:docmind/home/models/document_model.dart';
import 'package:docmind/home/presentation/widgets/home_view_body.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool _isEmptyTest = false; 

  static const _mockDocuments = [
    DocumentItem(
      id: '1',
      title: 'Q3 Financial Report.pdf',
      typeLabel: 'PDF',
      sizeLabel: '4.2 MB',
      dateLabel: 'Today',
      status: DocumentStatus.ready,
       numberOfPages: 25,
    ),
    DocumentItem(
      id: '2',
      title: 'Transformers Paper.pdf',
      typeLabel: 'PDF',
      sizeLabel: '1.8 MB',
      dateLabel: 'Yesterday',
      status: DocumentStatus.processing,
      progress: 0.68,
       numberOfPages: 25,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeViewBody(
        documents: _mockDocuments.isEmpty ? const[] : _mockDocuments ,
        onProfileTap: () {
          setState(() => _isEmptyTest = !_isEmptyTest);
        },
      ),
    );
  } 
}
