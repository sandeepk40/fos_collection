part of "view_pay_in_slip_bloc.dart";

abstract class ViewPayInSlipEvent extends Equatable {
  const ViewPayInSlipEvent();

  @override
  List<Object> get props => [];
}

class GetViewPaySlipEvent extends ViewPayInSlipEvent {
  @override
  // TODO: implement props
  const GetViewPaySlipEvent();
}

class OnTapFliterViewPaySlipTypeEvent extends ViewPayInSlipEvent {
  @override
  // TODO: implement props
  const OnTapFliterViewPaySlipTypeEvent(this.viewPayInSlipType);

  final ViewPayInSlipType viewPayInSlipType;
}
