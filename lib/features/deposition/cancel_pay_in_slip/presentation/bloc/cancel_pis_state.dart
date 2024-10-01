part of "cancel_pis_bloc.dart";

enum CancelPISStateStatus {
  initial,
  pisListSuccess,
  cancelPayInSlipSuccess,
  cancelPayInSlipFailure,
  failure,
  none,
}

final class CancelPISDataState extends Equatable {
  CancelPISDataState copyWith(
      {Key? key,
      final CancelPISStateStatus? cancelPisStateStatus,
      final String? errorMessage,
      final CancelPISEntity? cancelPISEntity,
      final List<ViewPayInSlipEntity>? payInSlips,
      final bool? isSelectAll,
      final bool? enableCancelPisButton}) {
    return CancelPISDataState(
      key: key ?? this.key,
      cancelPisStateStatus: cancelPisStateStatus ?? this.cancelPisStateStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      cancelPISEntity: cancelPISEntity ?? this.cancelPISEntity,
      payInSlips: payInSlips ?? this.payInSlips,
      isSelectAll: isSelectAll ?? this.isSelectAll,
      enableCancelPisButton:
          enableCancelPisButton ?? this.enableCancelPisButton,
    );
  }

  final CancelPISStateStatus cancelPisStateStatus;
  final Key? key;
  final String? errorMessage;
  final CancelPISEntity? cancelPISEntity;
  final bool? isSelectAll;
  final bool? enableCancelPisButton;
  final List<ViewPayInSlipEntity>? payInSlips;

  const CancelPISDataState(
      {this.cancelPisStateStatus = CancelPISStateStatus.initial,
      this.key,
      this.errorMessage,
      this.cancelPISEntity,
      this.payInSlips,
      this.isSelectAll = false,
      this.enableCancelPisButton = false});

  @override
  List<Object?> get props => [
        cancelPisStateStatus,
        key,
        errorMessage,
        payInSlips,
        isSelectAll,
        enableCancelPisButton,
        cancelPISEntity
      ];
}
