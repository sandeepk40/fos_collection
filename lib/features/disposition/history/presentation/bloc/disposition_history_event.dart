part of "disposition_history_bloc.dart";

@immutable
abstract class DispositionHistoryEvent {}

class IntialDataEvent extends DispositionHistoryEvent {
  final String hpaNumber;

  IntialDataEvent({this.hpaNumber = ""});
}

class DispositionHistoryApiEvent extends DispositionHistoryEvent {
  final String hpaNumber;
  final bool isSearch;

  DispositionHistoryApiEvent({required this.hpaNumber, this.isSearch = false});
}

class OnTapDispositionHistoryChipFilterTypeEvent
    extends DispositionHistoryEvent {
  final DispositionHistoryFilterType dispositionHistoryFilterType;

  OnTapDispositionHistoryChipFilterTypeEvent(
      {required this.dispositionHistoryFilterType});
}
