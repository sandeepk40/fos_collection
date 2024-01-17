import "package:intl/intl.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "../../domain/entities/allocated_account_offline_entity.dart";
import "../models/allocated_account_offline_resp.dart";

class AllocatedAccountOfflineEntityMapper {
  static List<AllocatedAccountDB> mapToDbModel(
      List<AllocatedAccountOfflineEntity?>? accounts) {
    DateTime currentDate = DateTime.now();
    currentDate =
        DateTime(currentDate.year, currentDate.month, currentDate.day);
    return accounts
            ?.map((e) => AllocatedAccountDB(
                e?.firstName ?? "",
                e?.lastName ?? "",
                e?.amount ?? 0.0,
                e?.riskRating?.dbValue ?? "",
                currentDate,
                e?.accountStatus?.dbValue ?? "",
                e?.loanAccountNumber ?? "",
                middleName: e?.middleName,
                currentDemand: e?.currentDemand,
                dDate: e?.dDate,
                openingDpd: e?.openingDpd,
                currentDpd: e?.currentDpd,
                ccReferred: e?.ccReferred,
                lastEmiDate: e?.lastEmiDate,
                frequency: e?.paymentFrequency?.dbValue,
                ageing: e?.ageing,
                dDay: e?.nextDueDay,
                openPTP: e?.openPTP,
                brokenPTP: e?.brokenPTP,
                newAllocation: e?.newAllocation,
                followUp: e?.isFollowup,
                nbd: e?.assetClassificationNPA,
                fullyPaid: e?.fullyPaid,
                partiallyPaid: e?.partiallyPaid,
                unpaidThisMonth: e?.unpaidForThisMonth,
                lastTwoMonthNoMovement: e?.lastTwoMonthNoMovement,
                lastThreeMonthNoMovement: e?.lastThreeMonthNoMovement,
                supervisorVisitNeeded: e?.supervisorVisitNeeded,
                preApprovedSettlementOffer: e?.isPresettlementApproved,
                approvedSettlement: e?.isSettlementApproved,
                legalInitiated: e?.legalInitiated,
                nachActive: e?.nachStatus,
                nonStarter: e?.nonStarter,
                monthOnBook36: e?.thirtyPlusSixMonthOnBook,
                aic: e?.aic,
                legalCharges: e?.legalCharges,
                cashHandlingCharges: e?.cashHandlingCharges,
                vehicleReleaseCharges: e?.vehicleReleaseCharges,
                chequeReturnCharges: e?.chequeReturnCharges,
                accountType: e?.accountType,
                totalOutstanding: e?.totalOutstanding,
                thirtyPlusSixtyOnBooks: e?.thirtyPlusSixMonthOnBook,
                assetClassificationNPA: e?.assetClassificationNPA,
                forwardFlow: e?.forwardFlow,
                rollBack: e?.rollBack,
                normalised: e?.normalised,
                stabilised: e?.stabilised,
                vehicleRegNumber: e?.vehicleRegNumber,
                lineOfBusiness: e?.lineOfBusiness,
                contractStatus: e?.contractStatus,
                clusterId: e?.clusterId,
                customerEmail: e?.customerEmail,
                customerName: e?.customerName,
                repoStatus: e?.repoStatus,
                totalOverdue: e?.totalOverdue,
                entityName: e?.entityName,
                isIndividual: e?.isIndividual,
                contactAddressDBList: e?.contactAddressEntityList
                        ?.map((e) => ContactAddressListDB(e.primaryBorrowerAddressId,
                            primaryBorrowerAddressType:
                                e.primaryBorrowerAddressType,
                            addressLine1: e.addressLine1,
                            addressLine2: e.addressLine2,
                            addressLine3: e.addressLine3,
                            state: e.state,
                            city: e.city))
                        .toList() ??
                    [],
                contactNumberDBList: e?.contactNumberEntityList
                        ?.map((e) => ContactNumberListDB(e.id, primaryBorrowerContactNumberType: e.type, contactNumber: e.phoneNumber, invalidContactNumber: e.isContactNumberValid))
                        .toList() ??
                    [],
                paymentHistoryDBList: e?.paymentHistoryItemEntityList?.map((e) => PaymentHistoryListDB(e.paymentId, paymentDate: e.paymentDate, amount: e.amount, receiptNo: e.receiptNo, paymentMode: e.paymentMode, mobileNo: e.mobileNo)).toList() ?? []))
            .toList() ??
        [];
  }

  static List<AllocatedAccountOfflineEntity>? mapToEntity(
      List<AllocatedAccountOfflineModel?>? models) {
    return models?.map((e) {
      CaseType? caseType = getAccountStatus(e?.accountStatus ?? "");
      DateTime? dlDate = parseDateFromString(e?.disposalLossDate ?? "");
      DateTime? bdDate = parseDateFromString(e?.badDebtDate ?? "");
      DateTime? dueDate = parseDateFromString(e?.dueDate ?? "");
      DateTime? lastEMIDate = parseDateFromString(e?.lastEMIDate ?? "");
      // DateTime? allocationDate = parseDateFromString(e.allocationDate);
      // DateTime? lastRecieptDate = parseDateFromString(e.lastRecieptDate);
      // DateTime? ccReferredDate = parseDateFromString(e.ccReferredDate);

      return AllocatedAccountOfflineEntity(
          firstName: e?.firstName,
          middleName: e?.middleName,
          lastName: e?.lastName,
          loanAccountNumber: e?.loanAccountNumber,
          accountStatus: caseType,
          amount: (caseType == CaseType.DL)
              ? e?.disposalLossAmount ?? 0.0
              : e?.overdueDemand ?? 0.0,
          currentDemand: e?.currentDemand,
          riskRating: getRiskType(e?.riskRating),
          dDate: caseType == CaseType.DL
              ? dlDate
              : (caseType == CaseType.BD ? bdDate : dueDate),
          openingDpd: int.tryParse(e?.openingDPD ?? ""),
          currentDpd: int.tryParse(e?.currentDPD ?? ""),
          lastEmiDate: lastEMIDate,
          openPTP: e?.openPTP,
          brokenPTP: e?.brokenPTP,
          assetClassificationNPA: e?.assetClassificationNPA,
          fullyPaid: e?.fullyPaid,
          partiallyPaid: e?.partiallyPaid,
          unpaidForThisMonth: e?.unpaidForThisMonth,
          nextDueDay: parseIntOrNull(e?.nextDueDay),
          ageing: e?.ageing,
          paymentFrequency: getPaymentFrequency(e?.paymentFrequency ?? ""),
          nachStatus: e?.nachStatus,
          nonStarter: e?.nonStarter,
          supervisorVisitNeeded: e?.supervisorVisit,
          isPresettlementApproved: e?.isPresettlementApproved,
          isSettlementApproved: e?.isSettlementApproved,
          ccReferred: e?.isCCReferred,
          thirtyPlusSixMonthOnBook: e?.thirtyPlusSixOnBooks,
          isFollowup: e?.isFollowup,
          forwardFlow: e?.forwardFlow,
          rollBack: e?.rollBack,
          normalised: e?.normalised,
          stabilised: e?.stabilised,
          lastTwoMonthNoMovement: e?.lastTwoMonthNoMovement,
          lastThreeMonthNoMovement: e?.lastThreeMonthNoMovement,
          newAllocation: e?.newAllocation,
          legalInitiated: e?.legalInitiated,
          aic: e?.aic,
          legalCharges: e?.legalCharges,
          cashHandlingCharges: e?.cashHandlingCharges,
          vehicleReleaseCharges: e?.vehicleReleaseCharges,
          chequeReturnCharges: e?.chequeReturnCharges,
          accountType: e?.accountType,
          totalOutstanding: e?.totalOutstanding,
          // fatherName: e.fatherName,
          // allocationDate: allocationDate,
          // lastRecieptDate: lastRecieptDate,
          // totalOutstanding: e.totalOutstanding,
          // ccReferredDate: ccReferredDate,
          vehicleRegNumber: e?.vehicleRegNumber,
          lineOfBusiness: e?.lineOfBusiness,
          contractStatus: e?.contractStatus,
          clusterId: e?.clusterId,
          customerEmail: e?.customerEmail,
          customerName: e?.customerName,
          repoStatus: e?.repoStatus,
          totalOverdue: e?.totalOverdue,
          entityName: e?.entityName,
          isIndividual: e?.isIndividual,
          contactNumberEntityList: e?.contactNumberList
              ?.map((e) => ContactNumberEntity(
                  id: e.primaryBorrowerContactNumberId,
                  type: e.primaryBorrowerContactNumberType,
                  phoneNumber: e.contactNumber,
                  isContactNumberValid: e.invalidContactNumber))
              .toList(),
          contactAddressEntityList: e?.contactAddressList
              ?.map((e) => ContactAddressEntity(
                  primaryBorrowerAddressId: e.primaryBorrowerAddressId,
                  primaryBorrowerAddressType: e.primaryBorrowerAddressType,
                  addressLine1: e.addressLine1,
                  addressLine2: e.addressLine2,
                  addressLine3: e.addressLine3,
                  state: e.state,
                  city: e.city))
              .toList(),
          paymentHistoryItemEntityList: e?.paymentHistory
              ?.map((e) => PaymentHistoryItemEntity(
                  paymentId: e.paymentId,
                  mobileNo: e.mobileNo,
                  paymentMode: e.paymentMode,
                  receiptNo: e.receiptNo,
                  amount: e.amount,
                  paymentDate: e.paymentDate))
              .toList());
    }).toList();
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

  static RiskType? getRiskType(String? riskRating) {
    switch (riskRating?.toLowerCase()) {
      case "very low":
        return RiskType.veryLowRisk;
      case "low":
        return RiskType.lowRisk;
      case "medium":
        return RiskType.mediumRisk;
      case "high":
        return RiskType.highRisk;
      case "very high":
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

  static int? parseIntOrNull(String? nextDueDay) {
    if (nextDueDay == null) {
      return null;
    } else {
      double dueDay = double.parse(nextDueDay);
      return dueDay.toInt();
    }
  }
}

extension RiskTypeExt on RiskType {
  String? get dbValue {
    switch (this) {
      case RiskType.veryLowRisk:
        return "Very Low";
      case RiskType.lowRisk:
        return "Low";
      case RiskType.mediumRisk:
        return "Medium";
      case RiskType.highRisk:
        return "High";
      case RiskType.veryHighRisk:
        return "Very High";
      default:
        return null;
    }
  }
}

extension CaseTypeExt on CaseType {
  String? get dbValue {
    switch (this) {
      case CaseType.PD:
        return "PD";
      case CaseType.SBC:
        return "SBC";
      case CaseType.HBC:
        return "HBC";
      case CaseType.NPC:
        return "NPC";
      case CaseType.BD:
        return "BD";
      case CaseType.DL:
        return "DL";
      default:
        return null;
    }
  }
}

extension PaymentFrequencyEnumExt on PaymentFrequencyEnum {
  String? get dbValue {
    switch (this) {
      case PaymentFrequencyEnum.monthly:
        return "Monthly";
      case PaymentFrequencyEnum.quarterly:
        return "Quarterly";
      case PaymentFrequencyEnum.halfYearly:
        return "Half-yearly";
      default:
        return null;
    }
  }
}
