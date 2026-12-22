
enum DocumentStatus {all ,  ready, processing, failed }

class DocumentItem {
  const DocumentItem({
    required this.id,
    required this.title,
    required this.typeLabel,
    required this.sizeLabel,
    required this.dateLabel,
    required this.status,
    required this.numberOfPages,
    this.progress,
  });

  final String id;
  final String title;
  final String typeLabel;
  final String sizeLabel;
  final String dateLabel;
  final int numberOfPages;
  final DocumentStatus status;
  final double? progress; 
}
