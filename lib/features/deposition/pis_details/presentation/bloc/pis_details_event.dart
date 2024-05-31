part of "pis_details_bloc.dart";

@immutable
abstract class PISDetailsEvent extends Equatable {
  const PISDetailsEvent();

  @override
  List<Object> get props => [];
}

class GetPISDetailsEvent extends PISDetailsEvent {
  final PISDetailsRequestModel pisDetailsRequestModel;
  const GetPISDetailsEvent({required this.pisDetailsRequestModel});
}

class ShowRejectedPISDetailsEvent extends PISDetailsEvent {
  final PISDetailsEntity? rejectedPisDetailsEntity;
  ShowRejectedPISDetailsEvent(this.rejectedPisDetailsEntity);
}

class OnRectifyClickEvent extends PISDetailsEvent {
  final PISDetailsEntity? pisDetailsEntity;
  OnRectifyClickEvent(this.pisDetailsEntity);
}
