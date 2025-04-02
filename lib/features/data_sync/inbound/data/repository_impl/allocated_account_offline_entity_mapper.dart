import "package:intl/intl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:realm/realm.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/utils/functions_utils.dart";
import "../../../../accounts/account_details/data/model/payment_history_response_model.dart";
import "../models/allocated_account_offline_resp.dart";

class AllocatedAccountOfflineEntityMapper {
  static List<AllocatedAccountDB> mapToDbModel(
      {List<AllocatedAccountOfflineModel?>? models,
      required DateTime lastServerSyncDateTime}) {
    var tempModels =
        (models ?? []).whereType<AllocatedAccountOfflineModel>().toList();
    return tempModels.map((e) {
      CaseType? caseType = getAccountStatus(e.accountStatus);
      DateTime? dlDate = parseDateFromString(e.disposalLossDate ?? "");
      DateTime? bdDate = parseDateFromString(e.badDebtDate ?? "");
      DateTime? dueDate = parseDateFromString(e.dueDate ?? "");
      DateTime? lastEMIDate = parseDateFromString(e.lastEMIDate ?? "");
      DateTime? ptpDate = parseDate(e.ptpDate ?? "");
      DateTime? followUpDate = parseDate(e.followupDate ?? "");
      DateTime? srVisitStatusDspDate = parseDate(e.srVisitStatusDspDate ?? "");
      DateTime? srVisitStatusExpDate = parseDate(e.srVisitStatusExpDate ?? "");
      // DateTime? allocationDate = parseDateFromString(e.allocationDate);
      // DateTime? lastRecieptDate = parseDateFromString(e.lastRecieptDate);
      // DateTime? ccReferredDate = parseDateFromString(e.ccReferredDate);

      return AllocatedAccountDB(e.loanAccountNumber, lastServerSyncDateTime,
          firstName: e.firstName,
          lastName: e.lastName,
          amount: (caseType == CaseType.dl)
              ? e.disposalLossAmount ?? 0.0
              : e.overdueDemand ?? 0.0,
          riskRating: e.riskRating,
          accountStatus: e.accountStatus,
          middleName: e.middleName,
          currentDemand: e.currentDemand,
          dDate: caseType == CaseType.dl
              ? dlDate
              : (caseType == CaseType.bd ? bdDate : dueDate),
          openingDpd: int.tryParse(e.openingDPD ?? ""),
          currentDpd: int.tryParse(e.currentDPD ?? ""),
          ccReferred: e.isCCReferred,
          lastEmiDate: lastEMIDate,
          frequency: e.paymentFrequency,
          ageing: e.ageing,
          dDay: parseIntOrNull(e.nextDueDay),
          openPTP: e.openPTP,
          brokenPTP: e.brokenPTP,
          newAllocation: e.newAllocation,
          followUp: e.isFollowup,
          nbd: e.assetClassificationNPA,
          fullyPaid: e.fullyPaid,
          partiallyPaid: e.partiallyPaid,
          unpaidThisMonth: e.unpaidForThisMonth,
          lastTwoMonthNoMovement: e.lastTwoMonthNoMovement,
          lastThreeMonthNoMovement: e.lastThreeMonthNoMovement,
          supervisorVisitNeeded: e.supervisorVisit,
          preApprovedSettlementOffer: e.isPresettlementApproved,
          approvedSettlement: e.isSettlementApproved,
          legalInitiated: e.legalInitiated,
          nachActive: e.nachStatus,
          nonStarter: e.nonStarter,
          monthOnBook36: e.thirtyPlusSixOnBooks,
          aic: e.aic,
          legalCharges: e.legalCharges,
          cashHandlingCharges: e.cashHandlingCharges,
          vehicleReleaseCharges: e.vehicleReleaseCharges,
          chequeReturnCharges: e.chequeReturnCharges,
          accountType: e.accountType,
          totalOutstanding: e.totalOutstanding,
          thirtyPlusSixtyOnBooks: e.thirtyPlusSixOnBooks,
          /* same as monthOnBook36 */
          assetClassificationNPA: e.assetClassificationNPA,
          forwardFlow: e.forwardFlow,
          rollBack: e.rollBack,
          normalised: e.normalised,
          stabilised: e.stabilised,
          vehicleRegNumber: e.vehicleRegNumber,
          lineOfBusiness: e.lineOfBusiness,
          contractStatus: e.contractStatus,
          clusterId: e.clusterId,
          customerEmail: e.customerEmail,
          customerName: e.customerName,
          repoStatus: e.repoStatus,
          totalOverdue: e.totalOverdue,
          entityName: e.entityName,
          isIndividual: e.isIndividual,
          loanAccountBranchCode: e.loanAccountBranchCode,
          contactAddressDBList: e.contactAddressList
                  ?.map((e) => ContactAddressListDB(e.primaryBorrowerAddressId,
                      primaryBorrowerAddressType: e.primaryBorrowerAddressType,
                      addressLine1: e.addressLine1,
                      addressLine2: e.addressLine2,
                      addressLine3: e.addressLine3,
                      state: e.state,
                      city: e.city,
                      zipCode: e.zipCode,
                      invalidAddress: e.invalidAddress))
                  .toList() ??
              [],
          contactNumberDBList: e.contactNumberList
                  ?.map((e) => ContactNumberListDB(
                        ObjectId(),
                        isMobileNo: e.isMobileNo,
                        primaryBorrowerContactNumberId:
                            e.primaryBorrowerContactNumberId,
                        primaryBorrowerContactNumberType:
                            e.primaryBorrowerContactNumberType,
                        contactNumber: e.contactNumber,
                        invalidContactNumber: e.invalidContactNumber,
                        isUnverified: e.isUnverified,
                      ))
                  .toList() ??
              [],
          isPTP: e.isPTP,
          isFollowup: e.isFollowup,
          isCycleDue: e.isCycleDue,
          ptpDate: ptpDate,
          followupDate: followUpDate,
          loanDetails: LoanDetailsDB(e.loanAccountNumber,
              loanAccountNumber: e.loanDetails?.loanAccountNumber ?? "",
              nextInstallmentAmout: e.loanDetails?.nextInstallmentAmout),
          vehicleDetails: VehicleDetailsDB(e.loanAccountNumber,
              serialNumber: e.vehicleDetails?.serialNumber ?? "",
              vehicleColor: e.vehicleDetails?.vehicleColour ?? "",
              vehicleMakeAndModel: e.vehicleDetails?.vehicleMakeAndModel ?? ""),
          is3BrokenPTP: e.is3BrokenPTP,
          linkedLoanCount: e.linkedLoanCount,
          srVisitReqStat: e.srVisitReqStat,
          srVisitStatusDspDate: srVisitStatusDspDate,
          srVisitStatusExpDate: srVisitStatusExpDate,
          nachOfflineStatus: e.nachOfflineStatus,
          isRepaymentAboveTwoLakh: e.isRepaymentAboveTwoLakh,
          aum: e.aum,openingAgeing: e.openingAgeing.toString(),currentAgeing: e.currentAgeing.toString());
    }).toList();
  }

  static DateTime? parseDate(String dateString) {
    return tryFunction(() => DateFormat("yyyy-MM-dd").parse(dateString));
  }

  static DateTime? parseDateFromString(String dateString) {
    String date = dateString;
    try {
      if (date.length >= 11) {
        date =
            "${date.substring(0, 4).toUpperCase()}${date.substring(4).toLowerCase()}";
      }
      return DateFormat("dd MMM yyyy").parse(date);
    } on FormatException {
      return null;
    } catch (error) {
      return null;
    }
  }

  static CaseType? getAccountStatus(String status) {
    switch (status) {
      case "PD":
        return CaseType.pd;
      case "SBC":
        return CaseType.sbc;
      case "HBC":
        return CaseType.hbc;
      case "NPC":
        return CaseType.npc;
      case "BD":
        return CaseType.bd;
      case "DL":
        return CaseType.dl;
      default:
        return null;
    }
  }

  static int? parseIntOrNull(String? nextDueDay) {
    if (nextDueDay == null) {
      return null;
    } else {
      double dueDay = double.parse(nextDueDay);
      return dueDay.toInt();
    }
  }

  static List<PaymentHistoryDataDB> mapToPaymentHistoryDataDbModel(
      List<PaymentHistoryData?>? models) {
    var tempModels = (models ?? []).whereType<PaymentHistoryData>().toList();
    return tempModels.map((e) {
      return PaymentHistoryDataDB(
        e.hpaNo,
        natchStatus: e.currentNACHMandateStatus,
        principalPlaceForBusiness: e.principalPlaceForBusiness,
        mahindraFinanceBranchAddress: e.mahindraFinanceBranchAddress,
        branch: e.branch,
        state: e.state,
        gstinnumber: e.gstinnumber,
        paymentHistory: e.paymentHistory
                ?.map((e) => PaymentHistoryDB(
                      ObjectId(),
                      receiptNo: e.receiptNo,
                      paymentId: e.paymentId,
                      amount: e.amount,
                      paymentDate: e.paymentDate,
                      paymentMode: e.paymentMode,
                      receiptHeaderKey: e.receiptHeaderKey,
                      refundAmount: e.refundAmount.toString(),
                      mobileNo: e.mobileNo,
                      instrumentNo: e.instrumentNo,
                      instrumentDate: e.instrumentDate,
                      ifscCode: e.ifscCode,
                      hasError: e.hasError,
                      denominationList: e.denominationList
                              ?.map((e) => PaymentDenominationDB(
                                    ObjectId(),
                                    denominationValue: e.value,
                                    quantity: e.quantity,
                                    total: e.total,
                                  ))
                              .toList() ??
                          [],
                      transactionDetails: e.transactionDetails
                              ?.map((e) => PaymentTransactionDetailDB(
                                    ObjectId(),
                                    transactionType: e.name,
                                    transactionAmount: e.value,
                                    insurance: e.insurance,
                                  ))
                              .toList() ??
                          [],
                    ))
                .toList() ??
            [],
      );
    }).toList();
  }
}
