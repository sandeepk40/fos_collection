import "package:equatable/equatable.dart";

import "../../domain/entities/roll_rate_page_entity.dart";

enum RollRateStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

abstract class RollRateState extends Equatable {
  const RollRateState();

  @override
  List<Object?> get props => <Object?>[];
}

class RollRateCompletedState extends RollRateState {
  final RollRateStatus status;
  final String errorMessage;
  final RollRatePageEntity? data;

  const RollRateCompletedState(
      {this.status = RollRateStatus.none,
      this.errorMessage = "",
      this.data});

  RollRateCompletedState copyWith({
    String? errorMessage,
    RollRateStatus? status,
    RollRatePageEntity? pageData,
  }) {
    return RollRateCompletedState(
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        data: pageData ?? this.data);
  }

  @override
  List<Object?> get props => <Object?>[status, errorMessage, data];
}
