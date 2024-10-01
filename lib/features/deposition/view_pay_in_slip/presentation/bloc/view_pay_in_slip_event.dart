part of "view_pay_in_slip_bloc.dart";

sealed class ViewPayInSlipEvent extends Equatable {
  const ViewPayInSlipEvent();

  @override
  List<Object> get props => [];
}

final class GetViewPaySlipEvent extends ViewPayInSlipEvent {
  @override
  const GetViewPaySlipEvent();
}

final class OnTapFliterViewPaySlipTypeEvent extends ViewPayInSlipEvent {
  final ViewPayInSlipType viewPayInSlipType;

  @override
  const OnTapFliterViewPaySlipTypeEvent(this.viewPayInSlipType);
}
