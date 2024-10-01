part of "repayment_schedule_bloc.dart";

sealed class RepaymentScheduleEvent extends Equatable {
  const RepaymentScheduleEvent();

  @override
  List<Object> get props => [];
}

final class GetRepaymentScheduleEvent extends RepaymentScheduleEvent {
  final RepaymentScheduleRequestModel repaymentScheduleRequestModel;

  const GetRepaymentScheduleEvent({
    required this.repaymentScheduleRequestModel,
  });
}
