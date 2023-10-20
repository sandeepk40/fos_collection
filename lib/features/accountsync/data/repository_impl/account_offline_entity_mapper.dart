import 'package:fos_collection/features/accountsync/data/models/allocated_account_db_model.dart';
import 'package:intl/intl.dart';

import '../../../accounts/domain/entities/account_listing_entity.dart';
import '../../domain/entities/account_offline_entity.dart';
import '../models/account_offline_resp.dart';

class AccountOfflineEntityMapper {
  static List<AllocatedAccountDBModel> mapToDbModel(
      List<AccountOfflineEntity> accounts) {
    return accounts
        .map((e) => AllocatedAccountDBModel(
              e.firstName,
              e.lastName,
              e.amount,
              e.riskRating?.dbValue ?? "",
              e.loanAccountNumber,
              DateTime.now(),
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
            ))
        .toList();
  }

  static List<AccountOfflineEntity> mapToEntity(
      List<AccountOfflineModel> models) {
    return models.map((e) {
      CaseType? caseType = getAccountStatus(e.accountStatus);
      DateTime? dlDate = parseDateFromString(e.disposalLossDate ?? "");
      DateTime? bdDate = parseDateFromString(e.badDebtDate ?? "");
      DateTime? dueDate = parseDateFromString(e.dueDate ?? "");
      DateTime? lastEMIDate = parseDateFromString(e.lastEMIDate ?? "");
      // DateTime? allocationDate = parseDateFromString(e.allocationDate);
      // DateTime? lastRecieptDate = parseDateFromString(e.lastRecieptDate);
      // DateTime? ccReferredDate = parseDateFromString(e.ccReferredDate);

      return AccountOfflineEntity(
        firstName: e.firstName,
        middleName: e.middleName,
        lastName: e.lastName,
        loanAccountNumber: e.loanAccountNumber,
        accountStatus: caseType,
        amount: (caseType == CaseType.dl)
            ? 0.0 /*NOTE: e.disposalLossAmount*/
            : double.tryParse(e.overdueDemand ?? "") ?? 0.0,
        currentDemand: double.tryParse(e.currentDemand ?? ""),
        riskRating: getRiskType(e.riskRating),
        dDate: caseType == CaseType.dl
            ? dlDate
            : (caseType == CaseType.bd ? bdDate : dueDate),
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
        ccReferred: e.ccReferred,
        thirtyPlusSixMonthOnBook: e.thirtyPlusSixOnBooks,
        isFollowup: e.isFollowup,
        forwardFlow: e.forwardFlow,
        rollBack: e.rollBack,
        normalised: e.normalised,
        stabilised: e.stabilised,
        lastTwoMonthNoMovement: e.lastTwoMonthNoMovement,
        lastThreeMonthNoMovement: e.lastThreeMonthNoMovement,
        legalInitiated: null,
        /*NOTE: e.legalInitiated*/
        afc: null,
        /*NOTE: e.afc*/
        newAllocation: null, /*NOTE: e.newAllocation*/
        // fatherName: e.fatherName,
        // allocationDate: allocationDate,
        // lastRecieptDate: lastRecieptDate,
        // totalOutstanding: e.totalOutstanding,
        // ccReferredDate: ccReferredDate,
      );
    }).toList();
  }

  static DateTime? parseDateFromString(String date) {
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
        return CaseType.pd;
      case "SBC":
        return CaseType.sbc;
      case "HBC":
        return CaseType.hbc;
      case "NPA":
        return CaseType.npa;
      case "BD":
        return CaseType.bd;
      case "DL":
        return CaseType.dl;
      default:
        return null;
    }
  }

  static RiskTypeEnum? getRiskType(String riskRating) {
    switch (riskRating) {
      case "Very Low Risk":
        return RiskTypeEnum.veryLowRisk;
      case "Low Risk":
        return RiskTypeEnum.lowRisk;
      case "Medium Risk":
        return RiskTypeEnum.mediumRisk;
      case "High Risk":
        return RiskTypeEnum.highRisk;
      case "Very High Risk":
        return RiskTypeEnum.veryHighRisk;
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

extension RiskTypeExt on RiskTypeEnum {
  String? get dbValue {
    switch (this) {
      case RiskTypeEnum.veryLowRisk:
        return 'Very Low Risk';
      case RiskTypeEnum.lowRisk:
        return 'Low Risk';
      case RiskTypeEnum.mediumRisk:
        return 'Medium Risk';
      case RiskTypeEnum.highRisk:
        return 'High Risk';
      case RiskTypeEnum.veryHighRisk:
        return 'Very High Risk';
      default:
        return null;
    }
  }
}

extension CaseTypeExt on CaseType {
  String? get dbValue {
    switch (this) {
      case CaseType.pd:
        return 'PD';
      case CaseType.sbc:
        return 'SBC';
      case CaseType.hbc:
        return 'HBC';
      case CaseType.npa:
        return 'NPA';
      case CaseType.bd:
        return 'BD';
      case CaseType.dl:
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
