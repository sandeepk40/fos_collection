part of "disposition_history_details_bloc.dart";

sealed class PtpMomHistoryDetailsEvent {}

final class IntialDataHistoryDetailsEvent extends PtpMomHistoryDetailsEvent {
  final String hpaNumber;
  final String refrenceNumber;

  IntialDataHistoryDetailsEvent(
      {this.hpaNumber = "", this.refrenceNumber = ""});
}

final class AttachmentDownloadApiEvent extends PtpMomHistoryDetailsEvent {
  final String documentVersionId;
  final FileType fileType;
  final String fileName;

  AttachmentDownloadApiEvent(
      {required this.documentVersionId,
      required this.fileType,
      required this.fileName});
}

final class DispositionHistoryDetailsApiEvent
    extends PtpMomHistoryDetailsEvent {
  final String hpaNumber;
  final String refrenceNumber;

  DispositionHistoryDetailsApiEvent(
      {required this.hpaNumber, required this.refrenceNumber});
}
