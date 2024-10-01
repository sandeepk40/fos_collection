part of "view_pay_in_slip_bloc.dart";

sealed class ViewPayInSlipState extends Equatable {
  const ViewPayInSlipState();
}

final class ViewPayInSlipInitialState extends ViewPayInSlipState {
  @override
  List<Object> get props => [];
}

final class ViewPayInSlipLoadedState extends ViewPayInSlipState {
  final List<ViewPayInSlipEntity> viewPayInSlips;
  final Map<ViewPayInSlipType, int> pisTypeCount;

  @override
  ViewPayInSlipLoadedState(this.viewPayInSlips, this.pisTypeCount);

  @override
  List<Object?> get props => [viewPayInSlips, pisTypeCount];
}

final class ViewPayInSlipFailedState extends ViewPayInSlipState {
  final String errorMessage;

  const ViewPayInSlipFailedState(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}
