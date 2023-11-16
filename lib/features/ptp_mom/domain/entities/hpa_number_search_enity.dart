import "package:equatable/equatable.dart";

import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";

class HpaNumberSearchEntity extends Equatable {
  String? hpaNumber;
  String? overDueAmount;
  String? legalInitiated;
  List<ContactNumberEntity>? contactNumberEntity;
  List<ContactAddressEntity>? contactAddressEntity;

  HpaNumberSearchEntity(
      {this.hpaNumber,this.overDueAmount,this.legalInitiated, this.contactAddressEntity, this.contactNumberEntity});

  @override
  List<Object?> get props =>
      [hpaNumber, overDueAmount, contactNumberEntity, contactAddressEntity];
}
