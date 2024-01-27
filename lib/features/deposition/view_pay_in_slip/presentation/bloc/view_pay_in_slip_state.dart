part of "view_pay_in_slip_bloc.dart";

abstract class ViewPayInSlipState extends Equatable {
  const ViewPayInSlipState();
}

class ViewPayInSlipInitialState extends ViewPayInSlipState {
  @override
  List<Object> get props => [];
}

class ViewPayInSlipLoadedState extends ViewPayInSlipState {
  @override
  ViewPayInSlipLoadedState(this.viewPayInSlips, this.pisTypeCount);

  final List<ViewPayInSlipEntity> viewPayInSlips;
  final Map<ViewPayInSlipType, int> pisTypeCount;

  // TODO: implement props
  @override
  List<Object?> get props => [viewPayInSlips, pisTypeCount];
}

class ViewPayInSlipFailedState extends ViewPayInSlipState {
  const ViewPayInSlipFailedState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}
