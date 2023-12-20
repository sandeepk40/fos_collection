import "package:equatable/equatable.dart";

enum SOAStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

abstract class SOAState extends Equatable {
  const SOAState();
  @override
  List<Object?> get props => [];
}

class SOADataState extends SOAState {
  const SOADataState({this.status = SOAStatus.none});
  final SOAStatus status;

  SOADataState copyWith({
    SOAStatus? status,
  }) {
    return SOADataState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => <Object?>[status];
}
