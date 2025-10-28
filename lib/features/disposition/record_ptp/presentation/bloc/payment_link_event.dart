import "package:equatable/equatable.dart";
import "../../domain/entities/record_ptp_entity.dart";

sealed class PaymentLinkEvent extends Equatable {
  PaymentLinkEvent();
}

final class PaymentLinkFieldChangeEvent extends PaymentLinkEvent {
  PaymentLinkFieldChangeEvent({
    this.selectedContactNumberIndex,
    this.afcAmount,
    this.installmentAmount,
    this.craAmount,
  });
  final int? selectedContactNumberIndex;

  double? afcAmount;
  double? installmentAmount;
  double? craAmount;

  @override
  List<Object?> get props => [
        selectedContactNumberIndex,
        afcAmount,
        installmentAmount,
        craAmount,
      ];
}

final class InitialPaymentLinkEvent extends PaymentLinkEvent {
  final RecordPtpEntity? recordPtpEntity;
  InitialPaymentLinkEvent({this.recordPtpEntity});

  @override
  List<Object?> get props => [recordPtpEntity];
}

final class PaymentLinkOverDueInfoTappedEvent extends PaymentLinkEvent {
  @override
  List<Object?> get props => [];
}

final class PaymentLinkSubmitEvent extends PaymentLinkEvent {
  @override
  List<Object?> get props => [];
}
