part of 'disposition_history_details_bloc.dart';

@immutable
abstract class PtpMomHistoryDetailsEvent {}

class IntialDataHistoryDetailsEvent extends PtpMomHistoryDetailsEvent {
  final String hpaNumber;
  final String refrenceNumber;

  IntialDataHistoryDetailsEvent(
      {this.hpaNumber = "", this.refrenceNumber = ""});
}

class DispositionHistoryDetailsApiEvent extends PtpMomHistoryDetailsEvent {
  final String hpaNumber;
  final String refrenceNumber;

  DispositionHistoryDetailsApiEvent(
      {required this.hpaNumber, required this.refrenceNumber});
}
