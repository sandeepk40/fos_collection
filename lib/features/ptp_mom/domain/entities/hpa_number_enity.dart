import "package:equatable/equatable.dart";

import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";

class HpaNumberEntity extends Equatable {
  String? hpaNumber;
  String? overDueAmount;
  String? contractStatus;
  String? lineOfBusiness;
  String? repoStatus;
  String? legalInitiated;
  List<ContactNumberEntity>? contactNumberEntity;
  List<ContactAddressEntity>? contactAddressEntity;

  HpaNumberEntity({
    this.hpaNumber,
    this.overDueAmount,
    this.legalInitiated,
    this.contractStatus,
    this.repoStatus,
    this.lineOfBusiness,
    this.contactAddressEntity,
    this.contactNumberEntity,
  });

  @override
  List<Object?> get props =>
      [hpaNumber, overDueAmount, contactNumberEntity, contactAddressEntity];

  double oveDueAmountInDouble() {
    return (overDueAmount?.isNotEmpty ?? false)
        ? double.parse(overDueAmount!)
        : 0;
  }
}
