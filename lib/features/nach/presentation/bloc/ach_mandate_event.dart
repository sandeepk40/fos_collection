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
  const ACHMandateInitialEvent({this.listContactNumber});
}

class SelectACHValueEvent extends ACHMandateEvent {
  final String? selectedAchValue;
  const SelectACHValueEvent({this.selectedAchValue});
}

class SelectACHContactEvent extends ACHMandateEvent {
  final int? selectContactIndex;
  const SelectACHContactEvent({this.selectContactIndex});
}
