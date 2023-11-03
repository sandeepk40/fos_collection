import 'package:intl/intl.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/entities/allocated_account_offline_entity.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_offline_resp.dart';

class AllocatedAccountOfflineEntityMapper {
  static List<AllocatedAccountDB> mapToDbModel(
      List<AllocatedAccountOfflineEntity> accounts) {
    DateTime currentDate = DateTime.now();
    currentDate =
        DateTime(currentDate.year, currentDate.month, currentDate.day);
    return accounts
        .map((e) => AllocatedAccountDB(
              e.firstName,
              e.lastName,
              e.amount,
              e.riskRating?.dbValue ?? "",
              currentDate,
              e.loanAccountNumber,
              e.accountStatus?.dbValue ?? "",
              middleName: e.middleName,
              currentDemand: e.currentDemand,
              dDate: e.dDate,
              openingDpd: e.openingDpd,
              currentDpd: e.currentDpd,
              ccReferred: e.ccReferred,
              lastEmiDate: e.lastEmiDate,
              frequency: e.paymentFrequency?.dbValue,
              ageing: e.ageing,
              dDay: e.nextDueDay,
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
              supervisorVisitNeeded: e.supervisorVisitNeeded,
              preApprovedSettlementOffer: e.isPresettlementApproved,
              approvedSettlement: e.isSettlementApproved,
              legalInitiated: e.legalInitiated,
              nachActive: e.nachStatus,
              nonStarter: e.nonStarter,
              monthOnBook36: e.thirtyPlusSixMonthOnBook,
              afc: e.afc,
              forwardFlow: e.forwardFlow,
              rollBack: e.rollBack,
              normalised: e.normalised,
              stabilised: e.stabilised,
              vehicleRegNumber: e.vehicleRegNumber,
            ))
        .toList();
  }

  static List<AllocatedAccountOfflineEntity> mapToEntity(
      List<AllocatedAccountOfflineModel> models) {
    return models.map((e) {
      CaseType? caseType = getAccountStatus(e.accountStatus);
      DateTime? dlDate = parseDateFromString(e.disposalLossDate ?? "");
      DateTime? bdDate = parseDateFromString(e.badDebtDate ?? "");
      DateTime? dueDate = parseDateFromString(e.dueDate ?? "");
      DateTime? lastEMIDate = parseDateFromString(e.lastEMIDate ?? "");
      // DateTime? allocationDate = parseDateFromString(e.allocationDate);
      // DateTime? lastRecieptDate = parseDateFromString(e.lastRecieptDate);
      // DateTime? ccReferredDate = parseDateFromString(e.ccReferredDate);

      return AllocatedAccountOfflineEntity(
        firstName: e.firstName,
        middleName: e.middleName,
        lastName: e.lastName,
        loanAccountNumber: e.loanAccountNumber,
        accountStatus: caseType,
        amount: (caseType == CaseType.DL)
            ? e.disposalLossAmount ?? 0.0
            : e.overdueDemand ?? 0.0,
        currentDemand: e.currentDemand,
        riskRating: getRiskType(e.riskRating),
        dDate: caseType == CaseType.DL
            ? dlDate
            : (caseType == CaseType.BD ? bdDate : dueDate),
        openingDpd: int.tryParse(e.openingDPD ?? ""),
        currentDpd: int.tryParse(e.currentDPD ?? ""),
        lastEmiDate: lastEMIDate,
        openPTP: e.openPTP,
        brokenPTP: e.brokenPTP,
        assetClassificationNPA: e.assetClassificationNPA,
        fullyPaid: e.fullyPaid,
        partiallyPaid: e.partiallyPaid,
        unpaidForThisMonth: e.unpaidForThisMonth,
        nextDueDay: e.nextDueDay,
        ageing: e.ageing,
        paymentFrequency: getPaymentFrequency(e.paymentFrequency ?? ""),
        nachStatus: e.nachStatus,
        nonStarter: e.nonStarter,
        supervisorVisitNeeded: e.supervisorVisit,
        isPresettlementApproved: e.isPresettlementApproved,
        isSettlementApproved: e.isSettlementApproved,
        ccReferred: e.isCCReferred,
        thirtyPlusSixMonthOnBook: e.thirtyPlusSixOnBooks,
        isFollowup: e.isFollowup,
        forwardFlow: e.forwardFlow,
        rollBack: e.rollBack,
        normalised: e.normalised,
        stabilised: e.stabilised,
        lastTwoMonthNoMovement: e.lastTwoMonthNoMovement,
        lastThreeMonthNoMovement: e.lastThreeMonthNoMovement,
        newAllocation: e.newAllocation,
        legalInitiated: e.legalInitiated,
        afc: e.afc,
        // fatherName: e.fatherName,
        // allocationDate: allocationDate,
        // lastRecieptDate: lastRecieptDate,
        // totalOutstanding: e.totalOutstanding,
        // ccReferredDate: ccReferredDate,
        vehicleRegNumber: e.vehicleRegNumber,
      );
    }).toList();
  }

  static DateTime? parseDateFromString(String dateString) {
    String date = dateString;
    try {
      if (date.length >= 11) {
        date =
            "${date.substring(0, 4).toUpperCase()}${date.substring(4).toLowerCase()}";
      }
      return DateFormat('dd MMM yyyy').parse(date);
    } on FormatException {
      return null;
    } catch (error) {
      return null;
    }
  }

  static CaseType? getAccountStatus(String status) {
    switch (status) {
      case "PD":
        return CaseType.PD;
      case "SBC":
        return CaseType.SBC;
      case "HBC":
        return CaseType.HBC;
      case "NPC":
        return CaseType.NPC;
      case "BD":
        return CaseType.BD;
      case "DL":
        return CaseType.DL;
      default:
        return null;
    }
  }

  static RiskType? getRiskType(String riskRating) {
    switch (riskRating) {
      case "Very Low Risk":
        return RiskType.veryLowRisk;
      case "Low Risk":
        return RiskType.lowRisk;
      case "Medium Risk":
        return RiskType.mediumRisk;
      case "High Risk":
        return RiskType.highRisk;
      case "Very High Risk":
        return RiskType.veryHighRisk;
      default:
        return null;
    }
  }

  static PaymentFrequencyEnum? getPaymentFrequency(String frequency) {
    switch (frequency) {
      case "Monthly":
        return PaymentFrequencyEnum.monthly;
      case "Quarterly":
        return PaymentFrequencyEnum.quarterly;
      case "Half-yearly":
        return PaymentFrequencyEnum.halfYearly;
      default:
        return null;
    }
  }
}

extension RiskTypeExt on RiskType {
  String? get dbValue {
    switch (this) {
      case RiskType.veryLowRisk:
        return 'Very Low Risk';
      case RiskType.lowRisk:
        return 'Low Risk';
      case RiskType.mediumRisk:
        return 'Medium Risk';
      case RiskType.highRisk:
        return 'High Risk';
      case RiskType.veryHighRisk:
        return 'Very High Risk';
      default:
        return null;
    }
  }
}

extension CaseTypeExt on CaseType {
  String? get dbValue {
    switch (this) {
      case CaseType.PD:
        return 'PD';
      case CaseType.SBC:
        return 'SBC';
      case CaseType.HBC:
        return 'HBC';
      case CaseType.NPC:
        return 'NPC';
      case CaseType.BD:
        return 'BD';
      case CaseType.DL:
        return 'DL';
      default:
        return null;
    }
  }
}

extension PaymentFrequencyEnumExt on PaymentFrequencyEnum {
  String? get dbValue {
    switch (this) {
      case PaymentFrequencyEnum.monthly:
        return 'Monthly';
      case PaymentFrequencyEnum.quarterly:
        return 'Quarterly';
      case PaymentFrequencyEnum.halfYearly:
        return 'Half-yearly';
      default:
        return null;
    }
  }
}
