import "package:equatable/equatable.dart";
import "../../domain/entities/record_ptp_entity.dart";

sealed class PaymentLinkEvent extends Equatable {
  PaymentLinkEvent();
}

final class PaymentLinkFieldChangeEvent extends PaymentLinkEvent {
  PaymentLinkFieldChangeEvent({this.selectedContactNumberIndex});
  final int? selectedContactNumberIndex;

  @override
  List<Object?> get props => [selectedContactNumberIndex];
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
