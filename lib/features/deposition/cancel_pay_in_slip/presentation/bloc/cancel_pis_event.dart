part of "cancel_pis_bloc.dart";

sealed class CancelPISEvent extends Equatable {
  const CancelPISEvent();
  @override
  List<Object> get props => [];
}

final class GetPISListEvent extends CancelPISEvent {
  const GetPISListEvent();
}

final class SelectAllPISEvent extends CancelPISEvent {
  final bool? selectAllValue;
  const SelectAllPISEvent({this.selectAllValue});
}

final class SelectManuallyPISEvent extends CancelPISEvent {
  final bool? selectedValue;
  final int index;
  const SelectManuallyPISEvent({this.selectedValue, required this.index});
}

final class CancelPISButtonClickEvent extends CancelPISEvent {
  const CancelPISButtonClickEvent();
}
