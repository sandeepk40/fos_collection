part of "cancel_pis_bloc.dart";

abstract class CancelPISEvent extends Equatable {
  const CancelPISEvent();
  @override
  List<Object> get props => [];
}

class GetPISListEvent extends CancelPISEvent {
  const GetPISListEvent();
}

class SelectAllPISEvent extends CancelPISEvent {
  final bool? selectAllValue;
  const SelectAllPISEvent({this.selectAllValue});
}

class SelectManuallyPISEvent extends CancelPISEvent {
  final bool? selectedValue;
  final int index;
  const SelectManuallyPISEvent({this.selectedValue, required this.index});
}

class CancelPISButtonClickEvent extends CancelPISEvent {
  const CancelPISButtonClickEvent();
}
