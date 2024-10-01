part of "disposition_history_bloc.dart";

sealed class DispositionHistoryEvent {}

final class IntialDataEvent extends DispositionHistoryEvent {
  final String hpaNumber;

  IntialDataEvent({this.hpaNumber = ""});
}

final class DispositionHistoryApiEvent extends DispositionHistoryEvent {
  final String hpaNumber;
  final bool isSearch;

  DispositionHistoryApiEvent({required this.hpaNumber, this.isSearch = false});
}

final class OnTapDispositionHistoryChipFilterTypeEvent
    extends DispositionHistoryEvent {
  final DispositionHistoryFilterType dispositionHistoryFilterType;

  OnTapDispositionHistoryChipFilterTypeEvent(
      {required this.dispositionHistoryFilterType});
}
