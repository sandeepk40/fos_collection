part of "repayment_schedule_bloc.dart";

@immutable
abstract class RepaymentScheduleEvent extends Equatable {
  const RepaymentScheduleEvent();

  @override
  List<Object> get props => [];
}

class GetRepaymentScheduleEvent extends RepaymentScheduleEvent {
  final RepaymentScheduleRequestModel repaymentScheduleRequestModel;

  const GetRepaymentScheduleEvent({
    required this.repaymentScheduleRequestModel,
  });
}
