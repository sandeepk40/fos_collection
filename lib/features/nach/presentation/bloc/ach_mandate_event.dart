import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../../../core/entity/contact_number_entity.dart";

@immutable
abstract class ACHMandateEvent extends Equatable {
  const ACHMandateEvent();
  @override
  List<Object> get props => [];
}

class ACHMandateInitialEvent extends ACHMandateEvent {
  final List<ContactNumberEntity>? listContactNumber;
  final double? installmentAmount;
  final String? loanAccountNumber;
  final String? bankAccountNumber;
  const ACHMandateInitialEvent(
      {this.listContactNumber,
      this.installmentAmount,
      this.loanAccountNumber,
      this.bankAccountNumber});
}

class SelectACHValueEvent extends ACHMandateEvent {
  final String? selectedAchValue;
  const SelectACHValueEvent({this.selectedAchValue});
}

class SelectACHContactEvent extends ACHMandateEvent {
  final int? selectContactIndex;
  const SelectACHContactEvent({this.selectContactIndex});
}

class ACHProceedButtonEvent extends ACHMandateEvent {
  const ACHProceedButtonEvent();
}
