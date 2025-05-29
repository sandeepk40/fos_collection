import "package:collection/collection.dart";
import "package:equatable/equatable.dart";

import "../../../../../core/entity/contact_number_entity.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";

class LinkedLoanDataEntity extends Equatable {
  int? totalNoOfAccountsToDisplay;
  int? totalNoOfAccounts;
  String? customerName;
  List<LinkedLoanItemEntity>? linkedLoans;
  List<ContactNumberEntity>? contactNumberList;
  List<ContactAddressEntity>? contactAddressList;

  LinkedLoanDataEntity({
    this.totalNoOfAccountsToDisplay,
    this.totalNoOfAccounts,
    this.customerName,
    this.linkedLoans,
    this.contactNumberList,
    this.contactAddressList,
  });

  LinkedLoanDataEntity copyWith(
      {totalNoOfAccountsToDisplay,
      int? totalNoOfAccounts,
      String? customerName,
      List<LinkedLoanItemEntity>? linkedLoans,
      List<ContactNumberEntity>? contactNumberList,
      List<ContactAddressEntity>? contactAddressList}) {
    return LinkedLoanDataEntity(
      totalNoOfAccountsToDisplay:
          totalNoOfAccountsToDisplay ?? this.totalNoOfAccountsToDisplay,
      totalNoOfAccounts: totalNoOfAccounts ?? this.totalNoOfAccounts,
      customerName: customerName ?? this.customerName,
      linkedLoans: linkedLoans ?? this.linkedLoans,
      contactNumberList: contactNumberList ?? this.contactNumberList,
      contactAddressList: contactAddressList ?? this.contactAddressList,
    );
  }

  @override
  List<Object?> get props => [
        totalNoOfAccountsToDisplay,
        totalNoOfAccounts,
        customerName,
        linkedLoans,
        contactNumberList,
        contactAddressList
      ];
}

enum LinkedLoanContractStatus {
  disposalLoss("Disposal Loss"),
  badDebt("Bad Debt"),
  npa("NPA"),
  probableNPA("Probable NPA"),
  standard("Standard");

  final String value;

  const LinkedLoanContractStatus(this.value);

  static LinkedLoanContractStatus? type(String value) {
    return LinkedLoanContractStatus.values
        .firstWhereOrNull((element) => element.value == value);
  }
}

class LinkedLoanItemEntity extends Equatable {
  String? accountName;
  String? currentDemand;
  String? openingDPD;
  String? currentDPD;
  String? aic;
  String? openingAgeing;
  String? currentAgeing;
  String? dDate;
  String? amount;
  LinkedLoanContractStatus? contractStatusType;
  String? contractStatus;
  int? updatesCount;
  String? lineOfBusiness;
  String? hpaNo;
  String? executiveName;
  String? allocationUser;
  String? executiveContactNumber;
  DispositionAlertEntity? dispositionAlert;
  NonDispositionAlertEntity? nonDispositionAlert;
  bool? allocatedUser;
  bool? isAllocatedToMyReportee;

  LinkedLoanItemEntity(
      {this.contractStatusType,
      this.contractStatus,
      this.updatesCount,
      this.lineOfBusiness,
      this.hpaNo,
      this.executiveName,
      this.allocationUser,
      this.executiveContactNumber,
      this.dispositionAlert,
      this.nonDispositionAlert,
      this.allocatedUser,
      this.isAllocatedToMyReportee,
      this.accountName,
      this.aic,
      this.amount,
      this.currentAgeing,
      this.currentDPD,
      this.currentDemand,
      this.dDate,
      this.openingAgeing,
      this.openingDPD});

  LinkedLoanItemEntity copyWith(
      {LinkedLoanContractStatus? contractStatusType,
      String? contractStatus,
      int? updatesCount,
      String? lineOfBusiness,
      String? hpaNo,
      String? executiveName,
      String? allocationUser,
      String? executiveContactNumber,
      DispositionAlertEntity? dispositionAlert,
      NonDispositionAlertEntity? nonDispositionAlert,
      bool? allocatedUser,
      bool? isAllocatedToMyReportee,
      String? accountName,
      String? currentDemand,
      String? openingDPD,
      String? currentDPD,
      String? aic,
      String? openingAgeing,
      String? currentAgeing,
      String? dDate,
      String? amount}) {
    return LinkedLoanItemEntity(
        contractStatusType: contractStatusType ?? this.contractStatusType,
        contractStatus: contractStatus ?? this.contractStatus,
        updatesCount: updatesCount ?? this.updatesCount,
        lineOfBusiness: lineOfBusiness ?? this.lineOfBusiness,
        hpaNo: hpaNo ?? this.hpaNo,
        executiveName: executiveName ?? this.executiveName,
        allocationUser: allocationUser ?? this.allocationUser,
        executiveContactNumber:
            executiveContactNumber ?? this.executiveContactNumber,
        dispositionAlert: dispositionAlert ?? this.dispositionAlert,
        nonDispositionAlert: nonDispositionAlert ?? this.nonDispositionAlert,
        allocatedUser: allocatedUser ?? this.allocatedUser,
        isAllocatedToMyReportee:
            isAllocatedToMyReportee ?? this.isAllocatedToMyReportee,
        accountName: accountName ?? this.accountName,
        currentDemand: currentDemand ?? this.currentDemand,
        openingDPD: openingDPD ?? this.openingDPD,
        openingAgeing: openingAgeing ?? this.openingAgeing,
        currentDPD: currentDPD ?? this.currentDPD,
        currentAgeing: currentDPD ?? this.currentDPD,
        aic: aic ?? this.aic,
        dDate: dDate ?? this.dDate,
        amount: amount ?? this.amount);
  }

  @override
  List<Object?> get props => [
        contractStatusType,
        contractStatus,
        updatesCount,
        lineOfBusiness,
        hpaNo,
        executiveName,
        allocationUser,
        executiveContactNumber,
        dispositionAlert,
        nonDispositionAlert,
        allocatedUser,
        isAllocatedToMyReportee,
        accountName,
        aic,
        amount,
        currentAgeing,
        currentDPD,
        currentDemand,
        dDate,
        openingAgeing,
        openingDPD
      ];
}

class DispositionAlertEntity extends Equatable {
  String? disposition;
  String? subDisposition;
  String? actionCode;
  String? dispositionAlertDate;

  DispositionAlertEntity({
    this.disposition,
    this.subDisposition,
    this.actionCode,
    this.dispositionAlertDate,
  });

  DispositionAlertEntity copyWith({
    String? disposition,
    String? subDisposition,
    String? actionCode,
    String? dispositionAlertDate,
  }) {
    return DispositionAlertEntity(
      disposition: disposition ?? this.disposition,
      subDisposition: subDisposition ?? this.subDisposition,
      actionCode: actionCode ?? this.actionCode,
      dispositionAlertDate: dispositionAlertDate ?? this.dispositionAlertDate,
    );
  }

  @override
  List<Object?> get props => [
        disposition,
        subDisposition,
        actionCode,
        dispositionAlertDate,
      ];
}

class NonDispositionAlertEntity extends Equatable {
  bool? legalInitiated;
  String? legalInitiatedDate;
  double? paymentAmount;
  String? paymentDate;
  String? repossessionDate;
  String? repossessionStatus;

  NonDispositionAlertEntity({
    this.legalInitiated,
    this.legalInitiatedDate,
    this.paymentAmount,
    this.paymentDate,
    this.repossessionDate,
    this.repossessionStatus,
  });

  NonDispositionAlertEntity copyWith({
    bool? legalInitiated,
    String? legalInitiatedDate,
    double? paymentAmount,
    String? paymentDate,
    String? repossessionDate,
    String? repossessionStatus,
  }) {
    return NonDispositionAlertEntity(
      legalInitiated: legalInitiated ?? this.legalInitiated,
      legalInitiatedDate: legalInitiatedDate ?? this.legalInitiatedDate,
      paymentAmount: paymentAmount ?? this.paymentAmount,
      paymentDate: paymentDate ?? this.paymentDate,
      repossessionDate: repossessionDate ?? this.repossessionDate,
      repossessionStatus: repossessionStatus ?? this.repossessionStatus,
    );
  }

  @override
  List<Object?> get props => [
        legalInitiated,
        legalInitiatedDate,
        paymentAmount,
        paymentDate,
        repossessionDate,
        repossessionStatus,
      ];
}
