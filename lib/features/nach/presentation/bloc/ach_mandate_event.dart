import "package:equatable/equatable.dart";

import "../../../../core/entity/contact_number_entity.dart";

sealed class ACHMandateEvent extends Equatable {
  const ACHMandateEvent();
  @override
  List<Object> get props => [];
}

final class ACHMandateInitialEvent extends ACHMandateEvent {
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

final class SelectACHValueEvent extends ACHMandateEvent {
  final String? selectedAchValue;
  const SelectACHValueEvent({this.selectedAchValue});
}

final class SelectACHContactEvent extends ACHMandateEvent {
  final int? selectContactIndex;
  const SelectACHContactEvent({this.selectContactIndex});
}

final class ACHProceedButtonEvent extends ACHMandateEvent {
  const ACHProceedButtonEvent();
}
