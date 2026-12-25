
import 'package:docmind/summary/presentation/models/Key_take_away.dart';

class DocumentSummary {
  const DocumentSummary({
    required this.fileName,
    required this.title,
    required this.formatLabel,
    required this.pageCount,
    required this.addedLabel,
    required this.sizeLabel,
    required this.sectionsCount,
    required this.paragraphs,
    required this.disclaimer,
    required this.takeaways,
  });

  final String fileName;
  final String title;
  final String formatLabel;
  final int pageCount;
  final String addedLabel;
  final String sizeLabel;
  final int sectionsCount;
  final List<String> paragraphs;
  final String disclaimer;
  final List<KeyTakeaway> takeaways;

  factory DocumentSummary.mockPlaceholder() {
    return const DocumentSummary(
      fileName: 'Q3 Financial Report.pdf',
      title: 'Q3 Financial Report',
      formatLabel: 'PDF',
      pageCount: 24,
      addedLabel: 'Added today',
      sizeLabel: '4.2 MB',
      sectionsCount: 6,
      paragraphs: [
        'Revenue reached \$4.2M, up 18% year over year, mostly from renewals. Gross margin held at 71%.',
        'Costs grew faster than revenue: cloud up 38%, support headcount up 12%. Operating margin fell to 9% from 14%. The report flags infrastructure as the first item to fix.',
      ],
      disclaimer: 'AI summary. Check the original page before you rely on a number.',
      takeaways: [
        KeyTakeaway(
          index: 1,
          text: 'Revenue grew 18% year over year to \$4.2M, driven by subscription renewals.',
        ),
        KeyTakeaway(
          index: 2,
          text: 'Cloud infrastructure spend rose 38%, the single largest cost increase.',
        ),
        KeyTakeaway(
          index: 3,
          text: 'Churn improved to 2.1% from 3.4%, after the onboarding changes in Q2.',
        ),
      ],
    );
  }
}
