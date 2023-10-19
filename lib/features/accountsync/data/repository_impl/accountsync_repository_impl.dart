import 'package:fos_collection/features/accountsync/data/datasource/accountsync_api.dart';
import 'package:fos_collection/features/accountsync/data/models/account_offline_resp.dart';
import 'package:fos_collection/features/accountsync/domain/entities/account_offline_entity.dart';
import 'package:intl/intl.dart';

import '../../../accounts/domain/entities/account_listing_entity.dart';

abstract class AccountSyncRepository {
  Future<List<dynamic>> fetchAllocatedAccountsForOffline(String allocationUser,
      DateTime? lastSyncDate, int pageNumber, int pageSize);
}

class AccountSyncRepositoryImpl implements AccountSyncRepository {
  AccountSyncRepositoryImpl(this._accountSyncApi);

  final AccountSyncApi _accountSyncApi;

  // final AccountSyncDb _accountSyncDb;

  @override
  Future<List<dynamic>> fetchAllocatedAccountsForOffline(String allocationUser,
      DateTime? lastSyncDate, int pageNumber, int pageSize) async {
    try {
      AccountOfflineResp resp =
          await _accountSyncApi.fetchAllocatedAccountsForOffline(
              allocationUser, lastSyncDate, pageNumber, pageSize);

      List<AccountOfflineEntity>? accounts =
          mapToEntity(resp.data.allocatedAccounts);

      // Save into database

      return [accounts, int.tryParse(resp.data.totalCount)];
    } catch (err) {
      print(err);
      return [];
    }
  }

  List<AccountOfflineEntity> mapToEntity(List<AccountOfflineModel> models) {
    return models.map((e) {
      CaseType caseType = getAccountStatus(e.accountStatus);
      DateTime? dlDate = parseDateFromString(e.disposalLossDate);
      DateTime? bdDate = parseDateFromString(e.badDebtDate);
      DateTime? dueDate = parseDateFromString(e.dueDate);
      DateTime? lastEMIDate = parseDateFromString(e.lastEMIDate);
      DateTime? allocationDate = parseDateFromString(e.allocationDate);
      DateTime? lastRecieptDate = parseDateFromString(e.lastRecieptDate);
      DateTime? ccReferredDate = parseDateFromString(e.ccReferredDate);

      return AccountOfflineEntity(
        firstName: e.firstName,
        middleName: e.middleName,
        fatherName: e.fatherName,
        lastName: e.lastName,
        loanAccountNumber: e.loanAccountNumber,
        accountStatus: caseType,
        amount: (caseType == CaseType.dl)
            ? 0.0 /*NOTE: e.disposalLossAmount*/
            : double.tryParse(e.overdueDemand) ?? 0.0,
        currentDemand: double.tryParse(e.currentDemand),
        riskRating: getRiskType(e.riskRating),
        dDate: caseType == CaseType.dl
            ? dlDate
            : (caseType == CaseType.bd ? bdDate : dueDate),
        openingDPD: int.tryParse(e.openingDPD),
        currentDPD: int.tryParse(e.currentDPD),
        lastEMIDate: lastEMIDate,
        isCCReferred: e.isCCReferred == "false" ? false : true,
        openPTP: e.openPTP,
        brokenPTP: e.brokenPTP,
        allocationDate: allocationDate,
        assetClassificationNPA: e.assetClassificationNPA,
        fullPaid: false /*NOTE: e.fullPaid*/,
        partiallyPaid: e.partiallyPaid,
        unpaidForThisMonth: e.unpaidForThisMonth,
        lastRecieptDate: lastRecieptDate,
        nextDueDay: int.tryParse(e.nextDueDay),
        ageing: e.ageing,
        paymentFrequency: e.paymentFrequency,
        totalOutstanding: double.tryParse(e.totalOutstanding) ?? 0.0,
        nachStatus: e.nachStatus,
        nonStarter: e.nonStarter,
        supervisorVisit: e.supervisorVisit,
        isPresettlementApproved: e.isPresettlementApproved,
        isSettlementApproved: e.isSettlementApproved,
        ccReferred: e.ccReferred,
        ccReferredDate: ccReferredDate,
        thirtyPlusSixOnBooks: e.thirtyPlusSixOnBooks,
        isFollowup: e.isFollowup,
      );
    }).toList();
  }

  DateTime? parseDateFromString(String date) {
    try {
      return DateFormat('dd-MM-yy').parse(date);
    } on FormatException {
      return null;
    } catch (error) {
      return null;
    }
  }

  CaseType getAccountStatus(String status) {
    switch (status) {
      case "PD":
        return CaseType.pd;
      case "SBC":
        return CaseType.sbc;
      case "HBC":
        return CaseType.hbc;
      case "NPA":
        return CaseType.npa;
      case "Bad Debt":
        return CaseType.bd;
      default:
        return CaseType.dl;
    }
  }

  RiskTypeEnum getRiskType(String riskRating) {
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
        return RiskTypeEnum.none;
    }
  }
}
