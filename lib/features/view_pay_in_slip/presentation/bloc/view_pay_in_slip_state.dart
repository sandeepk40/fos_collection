part of 'view_pay_in_slip_bloc.dart';

abstract class ViewPayInSlipState extends Equatable {
  const ViewPayInSlipState();
}

class ViewPayInSlipInitialState extends ViewPayInSlipState {
  @override
  List<Object> get props => [];
}

class ViewPayInSlipLoadedState extends ViewPayInSlipState {
  @override
  ViewPayInSlipLoadedState(this.viewPayInSlips);

  final List<ViewPayInSlipEntity> viewPayInSlips;

  // TODO: implement props
  List<Object?> get props => [viewPayInSlips];
}

class ViewPayInSlipFailedState extends ViewPayInSlipState {
  const ViewPayInSlipFailedState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}
