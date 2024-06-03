part of "disposition_history_details_bloc.dart";

@immutable
abstract class PtpMomHistoryDetailsEvent {}

class IntialDataHistoryDetailsEvent extends PtpMomHistoryDetailsEvent {
  final String hpaNumber;
  final String refrenceNumber;

  IntialDataHistoryDetailsEvent(
      {this.hpaNumber = "", this.refrenceNumber = ""});
}

class AttachmentDownloadApiEvent extends PtpMomHistoryDetailsEvent {
  final String documentVersionId;
  final FileType fileType;
  final String fileName;

  AttachmentDownloadApiEvent(
      {required this.documentVersionId,
      required this.fileType,
      required this.fileName});
}

class DispositionHistoryDetailsApiEvent extends PtpMomHistoryDetailsEvent {
  final String hpaNumber;
  final String refrenceNumber;

  DispositionHistoryDetailsApiEvent(
      {required this.hpaNumber, required this.refrenceNumber});
}
