import 'package:docmind/upload/presentation/views/upload_view.dart';
import 'package:docmind/upload/presentation/widgets/helpers/status_method.dart';
import 'package:docmind/upload/presentation/widgets/step_tile.dart';
import 'package:flutter/material.dart';
enum StepStatus { pending, active, completed, failed }
class WhatHappensNextCard extends StatefulWidget {
  final int totalPages;
  final UploadStage uploadStage ;

  const WhatHappensNextCard({super.key, required this.totalPages, required this.uploadStage });

  @override
  State<WhatHappensNextCard> createState() => _WhatHappensNextCardState();
}

class _WhatHappensNextCardState extends State<WhatHappensNextCard> {
   
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFECECF2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, size: 16, color: Color(0xFF6B5CE7)),
              SizedBox(width: 8),
              Text(
                'What happens next',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2328),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          StepTile(
            number: 1,
            title: 'Uploading',
            subtitle: 'Sent over a secure connection',
            status: statusForStep(1 , widget.uploadStage),
          ),
          const SizedBox(height: 14),
          StepTile(
            number: 2,
            title: 'Reading document',
            subtitle: 'All ${widget.totalPages} pages are indexed', 
            status: statusForStep(2 , widget.uploadStage),
        
          ),
          const SizedBox(height: 14),
          StepTile(
            number: 3,
            title: 'Summary ready',
            subtitle: 'Key points, page references, questions',
            status: statusForStep(3 , widget.uploadStage),
          ),
        ],
      ),
    );
  }
}

