part of "mandate_rectification_bloc.dart";

enum MandateRectificationStatus {
  none,
}

final class MandateRectificationState extends Equatable {
  final MandateRectificationStatus status;
  final SelectBankAccountListEntity? bankAccountListEntity;
  final bool isRectifyEnable;

  const MandateRectificationState(
      {this.status = MandateRectificationStatus.none,
      this.bankAccountListEntity,
      this.isRectifyEnable = false});

  MandateRectificationState copyWith({
    MandateRectificationStatus? status,
    bool? isRectifyEnable,
    SelectBankAccountListEntity? bankAccountListEntity,
  }) {
    return MandateRectificationState(
      status: status ?? this.status,
      isRectifyEnable: isRectifyEnable ?? this.isRectifyEnable,
      bankAccountListEntity:
          bankAccountListEntity ?? this.bankAccountListEntity,
    );
  }

  @override
  List<Object?> get props => [status, bankAccountListEntity, isRectifyEnable];
}
