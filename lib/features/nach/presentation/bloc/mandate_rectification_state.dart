part of "mandate_rectification_bloc.dart";

enum MandateRectificationStatus {
  none,
}

class MandateRectificationState extends Equatable {
  final MandateRectificationStatus status;
  final SelectBankAccountListEntity? bankAccountListEntity;

  const MandateRectificationState(
      {this.status = MandateRectificationStatus.none,
      this.bankAccountListEntity});

  MandateRectificationState copyWith({
    MandateRectificationStatus? status,
    SelectBankAccountListEntity? bankAccountListEntity,
  }) {
    return MandateRectificationState(
      status: status ?? this.status,
      bankAccountListEntity:
          bankAccountListEntity ?? this.bankAccountListEntity,
    );
  }

  @override
  List<Object?> get props => [status, bankAccountListEntity];
}
