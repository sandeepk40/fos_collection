part of "repayment_schedule_bloc.dart";

enum RepaymentScheduleStatus {
  initial,
  loading,
  repaymentScheduleAPISuccess,
  repaymentScheduleAPIFailure,
  none,
}

class RepaymentScheduleDataState extends Equatable {
  RepaymentScheduleDataState({
    this.status = RepaymentScheduleStatus.none,
    this.hpaNumber,
    this.errorMessage,
    this.repaymentScheduleEntityList,
  });

  final RepaymentScheduleStatus? status;
  final String? hpaNumber;
  final String? errorMessage;
  final RepaymentScheduleListEntity? repaymentScheduleEntityList;

  RepaymentScheduleDataState copyWith({
    RepaymentScheduleStatus? status,
    String? hpaNumber,
    String? errorMessage,
    RepaymentScheduleListEntity? repaymentScheduleEntityList,
  }) {
    return RepaymentScheduleDataState(
      status: status ?? this.status,
      hpaNumber: hpaNumber ?? this.hpaNumber,
      errorMessage: errorMessage ?? this.errorMessage,
      repaymentScheduleEntityList:
          repaymentScheduleEntityList ?? this.repaymentScheduleEntityList,
    );
  }

  @override
  List<Object?> get props => [
        status,
        hpaNumber,
        errorMessage,
        repaymentScheduleEntityList,
      ];
}
