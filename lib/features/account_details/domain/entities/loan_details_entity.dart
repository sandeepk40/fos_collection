import "dart:collection";

import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/features/account_details/domain/entities/repayment_schedule_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";
import "../../../../core/constants/app_strings.dart";

class LoanDetailsEntity {
  String? hpa;
  String? lineOfBusiness;
  String? contractType;
  String? loanDate;
  int? loanAmount;
  int? noOfInstallments;
  String? frequency;
  int? nextInstallmentAmout;
  String? nextInstallmentDate;
  String? futureSOH;
  String? contractStatus;
  String? openingDPD;
  String? currentDPD;
  String? peakAgeing;
  String? amountCollectedTillDate;
  String? noOfInstallmentsPaid;
  int? totalOverdue;
  int? chequeReturnCharges;
  int? aFC;
  int? legalCharges;
  int? vehicleReleaseCharges;
  int? cashHandlingCharges;
  String? npaCategory;
  String? disposalLossDate;
  String? deliquencyString;
  String? collectionPropensity;
  List<RepaymentScheduleEntity>? repaymentScheduleEntity;

  LoanDetailsEntity(
      {this.hpa,
      this.lineOfBusiness,
      this.contractType,
      this.loanDate,
      this.loanAmount,
      this.noOfInstallments,
      this.frequency,
      this.nextInstallmentAmout,
      this.nextInstallmentDate,
      this.futureSOH,
      this.contractStatus,
      this.openingDPD,
      this.currentDPD,
      this.peakAgeing,
      this.amountCollectedTillDate,
      this.noOfInstallmentsPaid,
      this.totalOverdue,
      this.chequeReturnCharges,
      this.aFC,
      this.legalCharges,
      this.vehicleReleaseCharges,
      this.cashHandlingCharges,
      this.npaCategory,
      this.disposalLossDate,
      this.deliquencyString,
      this.collectionPropensity,
      this.repaymentScheduleEntity});

  LinkedHashMap<String, List<TableCell>> loanDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kHpa] = [TableCell(cellText: hpa ?? "")];
    data[kLineOfBusiness] = [TableCell(cellText: lineOfBusiness ?? "")];
    data[kContractType] = [TableCell(cellText: contractType ?? "")];
    data[kLoanDate] = [TableCell(cellText: loanDate ?? "")];
    data[kLoanAmount] = [TableCell(cellText: "${loanAmount ?? 0}")];
    data[kNoOfInstallments] = [TableCell(cellText: "${noOfInstallments ?? 0}")];
    data[kFrequency] = [TableCell(cellText: frequency ?? "")];
    data[kNextInstallmentAmount] = [
      TableCell(cellText: "${nextInstallmentAmout ?? 0}")
    ];
    data[kNextInstallmentDate] = [
      TableCell(cellText: nextInstallmentDate ?? "")
    ];
    data[kFutureSOH] = [TableCell(cellText: futureSOH ?? "")];
    data[kContractStatus] = [TableCell(cellText: contractStatus ?? "")];
    data[kOpeningDPD] = [TableCell(cellText: openingDPD ?? "")];
    data[kCurrentDPD] = [TableCell(cellText: currentDPD ?? "")];
    data[kPeakAgeing] = [TableCell(cellText: peakAgeing ?? "")];
    data[kAmountCollectedTillDate] = [
      TableCell(cellText: amountCollectedTillDate ?? "")
    ];
    data[kNoOfInstallmentsPaid] = [
      TableCell(cellText: noOfInstallmentsPaid ?? "")
    ];
    data[kTotalOverdue] = [TableCell(cellText: "${totalOverdue ?? 0}")];
    data[kChequeReturnCharges] = [
      TableCell(cellText: "${chequeReturnCharges ?? 0}")
    ];
    data[kAFC] = [TableCell(cellText: "${aFC ?? 0}")];
    data[kLegalCharges] = [TableCell(cellText: "${legalCharges ?? 0}")];
    data[kVehicleReleaseCharges] = [
      TableCell(cellText: "${vehicleReleaseCharges ?? 0}")
    ];
    data[kCashHandlingCharges] = [
      TableCell(cellText: "${cashHandlingCharges ?? 0}")
    ];
    data[kNPACategory] = [TableCell(cellText: npaCategory ?? "")];
    data[kDisposalLossDate] = [TableCell(cellText: disposalLossDate ?? "")];
    data[kDeliquencyString] = [TableCell(cellText: deliquencyString ?? "")];
    data[kCollectionPropensity] = [
      TableCell(cellText: collectionPropensity ?? "", textColor: kHighRiskColor)
    ];
    data[kRepaymentScheduleView] = [
      TableCell(cellText: kView, isHyperLink: true)
    ];
    return data;
  }

  LinkedHashMap<String, List<TableCell>> getRepaymentScheduleDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data["Instalment No"] = [
      TableCell(cellText: "Instalment Date", isHeader: true),
      TableCell(cellText: "Instalment Amount", isHeader: true)
    ];
    repaymentScheduleEntity?.forEach((repaymentData) {
      data["${repaymentData.installmentNo}"] = [
        TableCell(cellText: "${repaymentData.installmentDate}"),
        TableCell(cellText: "${repaymentData.installmentAmount}")
      ];
    });
    return data;
  }
}
