import 'package:flutter/material.dart';

class UploadProgressCard extends StatelessWidget {
  final String title;
  final double progress; // من 0.0 لـ 1.0
  final String leftCaption;
  final String rightCaption;

  const UploadProgressCard({
    super.key,
    required this.title,
    required this.progress,
    required this.leftCaption,
    required this.rightCaption,
  });
 
  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);
    final percentage = (clampedProgress * 100).round();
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2328),
                ),
              ),
              Text(
                '$percentage%',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A3CE0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: clampedProgress,
              minHeight: 7,
              backgroundColor: const Color(0xFFECECF4),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF4A3CE0),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                leftCaption,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF8E959E),
                ),
              ),
              Text(
                rightCaption,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF8E959E),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
