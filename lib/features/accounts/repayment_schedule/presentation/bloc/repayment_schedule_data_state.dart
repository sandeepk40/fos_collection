part of "repayment_schedule_bloc.dart";

enum RepaymentScheduleStatus {
  initial,
  loading,
  repaymentScheduleAPISuccess,
  repaymentScheduleAPIFailure,
  none,
}

final class RepaymentScheduleDataState extends Equatable {
  RepaymentScheduleDataState({
    this.status = RepaymentScheduleStatus.none,
    this.errorMessage,
    this.repaymentScheduleEntityList,
  });

  final RepaymentScheduleStatus? status;
  final String? errorMessage;
  final RepaymentScheduleListEntity? repaymentScheduleEntityList;

  RepaymentScheduleDataState copyWith({
    RepaymentScheduleStatus? status,
    String? errorMessage,
    RepaymentScheduleListEntity? repaymentScheduleEntityList,
  }) {
    return RepaymentScheduleDataState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      repaymentScheduleEntityList:
          repaymentScheduleEntityList ?? this.repaymentScheduleEntityList,
    );
  }

  @override
  List<Object?> get props => [
        status,
        errorMessage,
        repaymentScheduleEntityList,
      ];
}
