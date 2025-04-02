import "package:equatable/equatable.dart";

enum SOAStatus {
  initial,
  autofinInitial,
  success,
  loading,
  failure,
  none,
  noDataFound
}

abstract class SOAState extends Equatable {
  const SOAState();
  @override
  List<Object?> get props => [];
}

class SOADataState extends SOAState {
  const SOADataState({this.status = SOAStatus.none, this.filePath});
  final SOAStatus status;
  final String? filePath;

  SOADataState copyWith({
    SOAStatus? status,
    String? filePath,
  }) {
    return SOADataState(
      status: status ?? this.status,
      filePath: filePath ?? this.filePath,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, filePath];
}
