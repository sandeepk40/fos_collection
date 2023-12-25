import "package:equatable/equatable.dart";

import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../account_details/domain/entities/contact_address_entity.dart";

//TODO - DO We NEED IT BALA
class RecordPtpHpaSearchEntity extends Equatable {
  final String? hpaNumber;
  final String? overDueAmount;
  final String? contractStatus;
  final String? lineOfBusiness;
  final String? repoStatus;
  final String? legalInitiated;
  final String? customerName;
  final String? accountType;
  final String? customerEmail;
  final String? clusterId;
  final List<ContactNumberEntity>? contactNumberEntity;
  final List<ContactAddressEntity>? contactAddressEntity;
  final bool? isCustomerVehicleTracebleStatus;
  final double? chequeReturnCharges;
  final double? aic;
  final double? legalCharges;
  final double? vehicleReleaseCharges;
  final double? cashHandlingCharges;
  final double? currentDemand;
  final double? overdueDemand;

  RecordPtpHpaSearchEntity({
    this.hpaNumber,
    this.overDueAmount,
    this.legalInitiated,
    this.contractStatus,
    this.repoStatus,
    this.lineOfBusiness,
    this.contactAddressEntity,
    this.contactNumberEntity,
    this.customerName,
    this.clusterId,
    this.customerEmail,
    this.isCustomerVehicleTracebleStatus = false,
    this.chequeReturnCharges,
    this.aic,
    this.cashHandlingCharges,
    this.legalCharges,
    this.vehicleReleaseCharges,
    this.currentDemand,
    this.overdueDemand,
    this.accountType,
  });

  @override
  List<Object?> get props => [
        hpaNumber,
        overDueAmount,
        legalInitiated,
        contractStatus,
        repoStatus,
        lineOfBusiness,
        contactNumberEntity,
        contactAddressEntity,
        customerName,
        clusterId,
        customerEmail,
        isCustomerVehicleTracebleStatus,
        chequeReturnCharges,
        aic,
        cashHandlingCharges,
        legalCharges,
        vehicleReleaseCharges,
        currentDemand,
        overdueDemand,
        accountType,
      ];

  RecordPtpHpaSearchEntity copyWith() {
    return RecordPtpHpaSearchEntity(
      hpaNumber: hpaNumber,
      overDueAmount: overDueAmount,
      contractStatus: contractStatus,
      lineOfBusiness: lineOfBusiness,
      repoStatus: repoStatus,
      legalInitiated: legalInitiated,
      contactNumberEntity:
          contactNumberEntity?.map((e) => e.copyWith()).toList(),
      contactAddressEntity:
          contactAddressEntity?.map((e) => e.copyWith()).toList(),
      isCustomerVehicleTracebleStatus: false,
      chequeReturnCharges: chequeReturnCharges,
      aic: aic,
      cashHandlingCharges: cashHandlingCharges,
      legalCharges: legalCharges,
      vehicleReleaseCharges: vehicleReleaseCharges,
      overdueDemand: overdueDemand,
      currentDemand: currentDemand,
      accountType: accountType,
    );
  }

  double oveDueAmountInDouble() {
    return (overDueAmount?.isNotEmpty ?? false)
        ? double.parse(overDueAmount!)
        : 0;
  }
}
