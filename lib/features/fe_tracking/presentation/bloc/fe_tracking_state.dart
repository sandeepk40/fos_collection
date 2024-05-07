import "package:equatable/equatable.dart";

enum FETrackingStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class FETrackingState extends Equatable {
  FETrackingState({this.status = FETrackingStatus.none});

  final FETrackingStatus status;

  FETrackingState copyWith({
    FETrackingStatus? status,
  }) {
    return FETrackingState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [status];
}
