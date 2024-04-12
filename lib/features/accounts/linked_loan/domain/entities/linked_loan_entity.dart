import "package:equatable/equatable.dart";

import "../../../../../core/entity/contact_number_entity.dart";

class LinkedLoanDataEntity extends Equatable {
  int? totalNoOfAccounts;
  String? customerName;
  List<LinkedLoanItemEntity>? linkedLoans;
  List<ContactNumberEntity>? contactNumerList;

  LinkedLoanDataEntity({
    this.totalNoOfAccounts,
    this.customerName,
    this.linkedLoans,
    this.contactNumerList,
  });

  LinkedLoanDataEntity copyWith(
      {int? totalNoOfAccounts,
      String? customerName,
      List<LinkedLoanItemEntity>? linkedLoans,
      List<ContactNumberEntity>? contactNumerList}) {
    return LinkedLoanDataEntity(
      totalNoOfAccounts: totalNoOfAccounts ?? this.totalNoOfAccounts,
      customerName: customerName ?? this.customerName,
      linkedLoans: linkedLoans ?? this.linkedLoans,
      contactNumerList: contactNumerList ?? this.contactNumerList,
    );
  }

  @override
  List<Object?> get props =>
      [totalNoOfAccounts, customerName, linkedLoans, contactNumerList];
}

class LinkedLoanItemEntity extends Equatable {
  String? contractStatus;
  int? updatesCount;
  String? lineOfBusiness;
  String? hpaNo;
  String? executiveFirstName;
  String? executiveLastName;
  String? allocationUser;
  String? executiveContactNumber;
  String? dispositionAlert;
  String? dispositionAlertDate;

  LinkedLoanItemEntity({
    this.contractStatus,
    this.updatesCount,
    this.lineOfBusiness,
    this.hpaNo,
    this.executiveFirstName,
    this.executiveLastName,
    this.allocationUser,
    this.executiveContactNumber,
    this.dispositionAlert,
    this.dispositionAlertDate,
  });

  LinkedLoanItemEntity copyWith({
    String? contractStatus,
    int? updatesCount,
    String? lineOfBusiness,
    String? hpaNo,
    String? executiveFirstName,
    String? executiveLastName,
    String? allocationUser,
    String? executiveContactNumber,
    String? dispositionAlert,
    String? dispositionAlertDate,
  }) {
    return LinkedLoanItemEntity(
      contractStatus: contractStatus ?? this.contractStatus,
      updatesCount: updatesCount ?? this.updatesCount,
      lineOfBusiness: lineOfBusiness ?? this.lineOfBusiness,
      hpaNo: hpaNo ?? this.hpaNo,
      executiveFirstName: executiveFirstName ?? this.executiveFirstName,
      executiveLastName: executiveLastName ?? this.executiveLastName,
      allocationUser: allocationUser ?? this.allocationUser,
      executiveContactNumber:
          executiveContactNumber ?? this.executiveContactNumber,
      dispositionAlert: dispositionAlert ?? this.dispositionAlert,
      dispositionAlertDate: dispositionAlertDate ?? this.dispositionAlertDate,
    );
  }

  @override
  List<Object?> get props => [
        contractStatus,
        updatesCount,
        lineOfBusiness,
        hpaNo,
        executiveFirstName,
        executiveLastName,
        allocationUser,
        executiveContactNumber,
        dispositionAlert,
        dispositionAlertDate,
      ];

  String name() {
    return "$executiveFirstName $executiveLastName";
  }
}
