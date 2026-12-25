import 'package:docmind/upload/presentation/widgets/what_happens_next_card.dart';
import 'package:flutter/material.dart';



class StepTile extends StatelessWidget {
  final int number;
  final String title;
  final String subtitle;
  final StepStatus status;
  final String? trailingText;

  const StepTile({
    super.key,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.status,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    final isPending = status == StepStatus.pending;
    final isFailed = status == StepStatus.failed;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBadge(),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isFailed
                      ? const Color(0xFFD93025)
                      : isPending
                          ? const Color(0xFF9AA0A6)
                          : const Color(0xFF1F2328),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12.5,
                  color: isPending
                      ? const Color(0xFFB0B5BC)
                      : const Color(0xFF6E747C),
                ),
              ),
            ],
          ),
        ),
        if (trailingText != null) ...[
          const SizedBox(width: 8),
          Text(
            trailingText!,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF8E959E),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildBadge() {
    switch (status) {
      case StepStatus.pending:
        return Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: Color(0xFFF1F0FA),
            shape: BoxShape.circle,
          ),
          child: Text(
            '$number',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6B5CE7),
            ),
          ),
        );
      case StepStatus.active:
        return const SizedBox(
          width: 28,
          height: 28,
          child: Padding(
            padding: EdgeInsets.all(5),
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      case StepStatus.completed:
        return Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: Color(0xFFE7F6EC),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, size: 16, color: Color(0xFF2E8B57)),
        );
      case StepStatus.failed:
        return Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: Color(0xFFFDECEC),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.close, size: 16, color: Color(0xFFD93025)),
        );
    }
  }
}
