import "package:equatable/equatable.dart";

import "../../data/model/soa_res_model.dart";
import "../../domain/entities/soa_entity.dart";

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
