part of "srp_bloc.dart";

enum SRPStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class SrpState extends Equatable {
  final SRPStatus status;
  final String errorMessage;
  final SRPDataEntity? srpDataEntity;

  SrpState(
      {this.status = SRPStatus.none,
      this.errorMessage = "",
      this.srpDataEntity});

  SrpState copyWith({
    SRPStatus? status,
    String? errorMessage,
    SRPDataEntity? srpDataEntity,
  }) {
    return SrpState(
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        srpDataEntity: srpDataEntity ?? this.srpDataEntity);
  }

  @override
  List<Object?> get props => [status, errorMessage, srpDataEntity];
}
