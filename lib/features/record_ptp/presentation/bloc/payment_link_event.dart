import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";

import "../../../account_details/domain/entities/contact_number_entity.dart";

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
  @override
  List<Object?> get props => [];
}

class PaymentLinkOverDueInfoTappedEvent extends PaymentLinkEvent {
  @override
  List<Object?> get props => [];
}

class PaymentLinkSubmitEvent extends PaymentLinkEvent {
  @override
  List<Object?> get props => [];
}
