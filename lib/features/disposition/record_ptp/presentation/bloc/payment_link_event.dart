import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";

import "../../../../../core/entity/contact_number_entity.dart";
import "../../domain/entities/record_ptp_entity.dart";

@immutable
abstract class PaymentLinkEvent extends Equatable {
  PaymentLinkEvent();
}

class PaymentLinkFieldChangeEvent extends PaymentLinkEvent {
  PaymentLinkFieldChangeEvent({this.selectContactEntity});
  final ContactNumberEntity? selectContactEntity;

  @override
  List<Object?> get props => [selectContactEntity];
}

class InitialPaymentLinkEvent extends PaymentLinkEvent {
  InitialPaymentLinkEvent({this.recordPtpEntity});

  RecordPtpEntity? recordPtpEntity;
  @override
  List<Object?> get props => [recordPtpEntity];
}

class PaymentLinkOverDueInfoTappedEvent extends PaymentLinkEvent {
  @override
  List<Object?> get props => [];
}

class PaymentLinkSubmitEvent extends PaymentLinkEvent {
  @override
  List<Object?> get props => [];
}

class CheckAllDeniedRestrictionPaymentEvent extends PaymentLinkEvent {
  @override
  List<Object?> get props => [];
}
