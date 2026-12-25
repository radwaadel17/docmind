 import 'package:docmind/upload/presentation/views/upload_view.dart';
import 'package:docmind/upload/presentation/widgets/what_happens_next_card.dart';

StepStatus statusForStep(int stepNumber, UploadStage uploadStage) {
  switch (stepNumber) {
    case 1:
      switch (uploadStage) {
        case UploadStage.fileSelected:
          return StepStatus.pending;
        case UploadStage.uploading:
          return StepStatus.active;
        case UploadStage.error:
          return StepStatus.failed;
        case UploadStage.processing:
        case UploadStage.success:
          return StepStatus.completed;
      }
    case 2:
      switch (uploadStage) {
        case UploadStage.fileSelected:
        case UploadStage.uploading:
          return StepStatus.pending;
        case UploadStage.processing:
          return StepStatus.active;
        case UploadStage.error:
          return StepStatus.failed ;
        case UploadStage.success:
          return StepStatus.completed;
      }
    default:
      switch (uploadStage) {
        case UploadStage.fileSelected:
        case UploadStage.uploading:
        case UploadStage.processing:
          return StepStatus.pending;
        case UploadStage.error:
          return StepStatus.failed;
        case UploadStage.success:
          return StepStatus.completed;
      }
  }
}
