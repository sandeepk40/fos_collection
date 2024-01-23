part of 'ptp_mom_history_bloc.dart';

@immutable
abstract class PtpMomHistoryEvent {}

class IntialDataEvent extends PtpMomHistoryEvent {
  final String hpaNumber;

  IntialDataEvent({this.hpaNumber = ""});
}

class PtpMomHistoryApiEvent extends PtpMomHistoryEvent {
  final String hpaNumber;
  final bool isSearch;

  PtpMomHistoryApiEvent({required this.hpaNumber, this.isSearch = false});
}

class OnTapPtpMomChipFilterTypeEvent extends PtpMomHistoryEvent {
  final PtpMomHistoryFilterType ptpMomHistoryFilterType;

  OnTapPtpMomChipFilterTypeEvent({required this.ptpMomHistoryFilterType});
}
