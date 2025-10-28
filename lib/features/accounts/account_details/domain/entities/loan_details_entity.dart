import "dart:collection";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../common/account/utils/allocated_accounts_utils.dart";
import "../../presentation/ui/components/table_widget.dart";

class LoanDetailsEntity {
  String? hpa;
  String? lineOfBusiness;
  String? contractType;
  String? loanDate;
  double? loanAmount;
  int? noOfInstallments;
  String? frequency;
  double? nextInstallmentAmount;
  String? nextInstallmentDate;
  double? futureSOH;
  double? aum;
  String? contractStatus;
  String? openingDPD;
  String? currentDPD;
  int? peakAgeing;
  double? amountCollectedTillDate;
  int? noOfInstallmentsPaid;
  double? totalOverdue;
  double? currentDemand;
  double? overdueDemand;
  int? openingAgeing;
  int? currentAgeing;
  double? chequeReturnCharges;
  double? aic;
  double? legalCharges;
  double? vehicleReleaseCharges;
  double? installmentAmount;
  String? npaCategory;
  String? disposalLossDate;
  String? deliquencyString;
  String? collectionPropensity;

  String? dueDay;
  String? dueDate;
  String? instalmentType;
  double? amountFinanced;
  int? tenure;
  double? rate;
  String? repoStatus;
  bool? preApprovedSettlementOffer;
  bool? approvedSettlement;
  bool? showLinkedLoanUpdates;
  bool? legalInitiated;

  LoanDetailsEntity(
      {this.hpa,
      this.lineOfBusiness,
      this.contractType,
      this.loanDate,
      this.loanAmount,
      this.noOfInstallments,
      this.frequency,
      this.nextInstallmentAmount,
      this.nextInstallmentDate,
      this.futureSOH,
      this.aum,
      this.contractStatus,
      this.openingDPD,
      this.currentDPD,
      this.peakAgeing,
      this.amountCollectedTillDate,
      this.noOfInstallmentsPaid,
      this.totalOverdue,
      this.currentDemand,
      this.overdueDemand,
      this.currentAgeing,
      this.openingAgeing,
      this.chequeReturnCharges,
      this.aic,
      this.legalCharges,
      this.vehicleReleaseCharges,
      this.npaCategory,
      this.disposalLossDate,
      this.deliquencyString,
      this.collectionPropensity,
      this.amountFinanced,
      this.dueDate,
      this.dueDay,
      this.instalmentType,
      this.installmentAmount,
      this.rate,
      this.tenure,
      this.repoStatus,
      this.approvedSettlement,
      this.preApprovedSettlementOffer,
      this.showLinkedLoanUpdates,
      this.legalInitiated});

  LinkedHashMap<String, List<TableCell>> loanDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kHpa] = [TableCell(cellText: hpa ?? "")];
    data[kLineOfBusiness] = [TableCell(cellText: lineOfBusiness ?? "")];
    data[kContractType] = [TableCell(cellText: contractType ?? "")];
    data[kLoanDate] = [TableCell(cellText: loanDate ?? "")];
    data[kLoanAmount] = [
      TableCell(
          cellText: "${CommonUtils.formatAmountWithCommas(loanAmount ?? 0.00)}")
    ];
    data[kNoOfInstallments] = [TableCell(cellText: "${noOfInstallments ?? 0}")];
    data[kFrequency] = [TableCell(cellText: frequency ?? "")];
    data[kInstallmentAmount] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(installmentAmount ?? 0.00)}")
    ];
    data[kDueDate] = [TableCell(cellText: dueDate ?? "")];
    data[kNextInstallmentAmount] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(nextInstallmentAmount ?? 0.00)}")
    ];
    data[kNextInstallmentDate] = [
      TableCell(cellText: nextInstallmentDate ?? "")
    ];
    data[kAUM] = [
      TableCell(cellText: "${CommonUtils.formatAmountWithCommas(aum ?? 0.00)}")
    ];
    data[kContractStatus] = [TableCell(cellText: contractStatus ?? "")];
    data[kOpeningDPD] = [
      TableCell(cellText: "${openingDPD ?? ""} (${openingAgeing ?? 0})")
    ];
    data[kCurrentDPD] = [
      TableCell(cellText: "${currentDPD ?? ""} (${currentAgeing ?? 0})")
    ];
    data[kPeakAgeing] = [TableCell(cellText: "${peakAgeing ?? 0}")];
    data[kAmountCollectedTillDate] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(amountCollectedTillDate ?? 0.00)}")
    ];
    data[kNoOfInstallmentsPaid] = [
      TableCell(cellText: "${noOfInstallmentsPaid ?? 0}")
    ];
    data[kTotalOverdue] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(CommonUtils.computeTotalOverDueAmountInLoan(this))}")
    ];
    data[kChequeReturnCharges] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(chequeReturnCharges ?? 0.00)}")
    ];
    data[kPenalCharges] = [
      TableCell(cellText: "${CommonUtils.formatAmountWithCommas(aic ?? 0.00)}")
    ];
    data[kLegalCharges] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(legalCharges ?? 0.00)}")
    ];
    data[kRepossessionCharges] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(vehicleReleaseCharges ?? 0.00)}")
    ];
    data[kDueDay] = [TableCell(cellText: dueDay ?? "")];
    data[kNPACategory] = [TableCell(cellText: npaCategory ?? "")];
    data[kDisposalLossDate] = [TableCell(cellText: disposalLossDate ?? "")];
    data[kDeliquencyString] = [TableCell(cellText: deliquencyString ?? "")];
    data[kCollectionPropensity] = [
      TableCell(
          cellText: collectionPropensity ?? "",
          textColor:
              AllocatedAccountsUtils.getRiskType(collectionPropensity ?? "")
                  .riskTypeColor)
    ];
    data[kRepaymentScheduleView] = [
      TableCell(cellText: kView, isHyperLink: true)
    ];
    return data;
  }

  LinkedHashMap<String, List<TableCell>> smeLoanDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kHpa] = [TableCell(cellText: hpa ?? "")];
    data[kLineOfBusiness] = [TableCell(cellText: lineOfBusiness ?? "")];
    data[kContractType] = [TableCell(cellText: contractType ?? "")];
    data[kLoanDate] = [TableCell(cellText: loanDate ?? "")];
    data[kLoanAmount] = [
      TableCell(
          cellText: "${CommonUtils.formatAmountWithCommas(loanAmount ?? 0.00)}")
    ];
    data[kNoOfInstallments] = [TableCell(cellText: "${noOfInstallments ?? 0}")];
    data[kFrequency] = [TableCell(cellText: frequency ?? "")];
    data[kInstallmentAmount] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(installmentAmount ?? 0.00)}")
    ];
    data[kDueDate] = [TableCell(cellText: dueDate ?? "")];
    data[kNextInstallmentAmount] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(nextInstallmentAmount ?? 0.00)}")
    ];
    data[kNextInstallmentDate] = [
      TableCell(cellText: nextInstallmentDate ?? "")
    ];
    data[kAUM] = [
      TableCell(cellText: "${CommonUtils.formatAmountWithCommas(aum ?? 0.00)}")
    ];
    data[kContractStatus] = [TableCell(cellText: contractStatus ?? "")];
    data[kOpeningDPD] = [
      TableCell(cellText: "${openingDPD ?? ""} (${openingAgeing ?? 0})")
    ];
    data[kCurrentDPD] = [
      TableCell(cellText: "${currentDPD ?? ""} (${currentAgeing ?? 0})")
    ];
    data[kAmountCollectedTillDate] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(amountCollectedTillDate ?? 0.00)}")
    ];
    data[kNoOfInstallmentsPaid] = [
      TableCell(cellText: "${noOfInstallmentsPaid ?? 0}")
    ];
    data[kTotalOverdue] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(totalOverdue ?? 0.00)}")
    ];
    data[kChequeReturnCharges] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(chequeReturnCharges ?? 0.00)}")
    ];
    data[kSmePenalCharges] = [
      TableCell(cellText: "${CommonUtils.formatAmountWithCommas(aic ?? 0.00)}")
    ];
    data[kDueDay] = [TableCell(cellText: dueDay ?? "")];
    data[kNPACategory] = [TableCell(cellText: npaCategory ?? "")];
    return data;
  }
}
