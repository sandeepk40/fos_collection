import "package:equatable/equatable.dart";

class LinkedLoanDataEntity extends Equatable {
  int? totalNoOfAccounts;
  String? customerName;
  List<LinkedLoanItemEntity>? linkedLoans;

  LinkedLoanDataEntity({
    this.totalNoOfAccounts,
    this.customerName,
    this.linkedLoans,
  });

  LinkedLoanDataEntity copyWith({
    int? totalNoOfAccounts,
    String? customerName,
    List<LinkedLoanItemEntity>? linkedLoans,
  }) {
    return LinkedLoanDataEntity(
      totalNoOfAccounts: totalNoOfAccounts ?? this.totalNoOfAccounts,
      customerName: customerName ?? this.customerName,
      linkedLoans: linkedLoans ?? this.linkedLoans,
    );
  }

  @override
  List<Object?> get props => [
        totalNoOfAccounts,
        customerName,
        linkedLoans,
      ];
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
