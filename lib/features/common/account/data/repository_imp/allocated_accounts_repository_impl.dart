import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "../../../../accounts/account_details/data/model/account_details_response_model.dart";
import "../../../../accounts/account_details/domain/entities/account_details_alert_entity.dart";
import "../../../../accounts/account_details/domain/entities/collateral_details_entity.dart";
import "../../../../accounts/account_details/domain/entities/loan_details_entity.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "../../domain/entities/contact_address_entity.dart";
import "../../utils/allocated_accounts_utils.dart";
import "../datasource/local/allocated_accounts_db_datasource.dart";
import "../datasource/remote/allocated_account_api.dart";
import "../model/allocated_account_resp_model.dart";
import "../../domain/entities/allocated_account_entity.dart";
import "../../domain/entities/allocated_account_request_entity.dart";
import "../../domain/repositories/allocated_accounts_repository.dart";
import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/string_extensions.dart";

class AllocatedAccountsRepositoryImpl extends AllocatedAccountsRepository {
  final NetworkConnectivityInfo networkInfo;
  final AllocatedAccountsDbDataSource accountListingDbDataSource;
  final AllocatedAccountSyncDBSource _dbSource;
  final AllocatedAccountApi _allocatedAccountApi;

  AllocatedAccountsRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo,
      AllocatedAccountsDbDataSource? accountListingDbDataSource,
      AllocatedAccountSyncDBSource? dbSource,
      AllocatedAccountApi? allocatedAccountApi})
      : networkInfo = networkInfo ?? NetworkConnectivityInfo(),
        accountListingDbDataSource =
            accountListingDbDataSource ?? AllocatedAccountsDbDataSourceImpl(),
        _allocatedAccountApi = allocatedAccountApi ??
            AllocatedAccountApi(CollectionNetworkClient().dio),
        _dbSource = dbSource ??
            AllocatedAccountSyncDBSourceImpl(
                buildNumber: databaseSchemaVersion);

  AllocatedAccountDataEntity fetchAllocatedAccountListingOffline(
      {AllocatedAccountsReqEntity? accountListingReqModel}) {
    Map<String, String?>? query =
        accountListingReqModel?.filterSortAttributes?.cast<String, String?>();

    List<AllocatedAccountDB> accountList =
        accountListingDbDataSource.fetchAccountListing(
            accountListingReqModel?.pageNumber ?? 1,
            accountListingReqModel?.pageSize ??
                AllocatedAccountsConstants.kPageSize,
            query,
            searchText: accountListingReqModel?.searchText,
            calendarDate: accountListingReqModel?.calendarDate,
            is3BrokenPTP: accountListingReqModel
                ?.additionalFilterAttributes?["is3BrokenPTP"]);

    List<AllocatedAccountEntity> accountListEntity =
        mapAccountListingOfflineEntity(
            accountListing: accountList,
            calendarDate: accountListingReqModel?.calendarDate);
    return AllocatedAccountDataEntity(
        allocatedAccounts: accountListEntity, totalCount: accountList.length);
  }

  bool verifyVerticalGlobalSearch({required bool isGlobalSearch}) {
    if (CommonUtils.isUserHaveLimitedAccess()) {
      return false;
    }
    return isGlobalSearch;
  }

  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel) async {
    if (await networkInfo.isInternetAvailable() == false ||
        ((accountListingReqModel?.searchText?.isNotEmpty ?? false) &&
            (accountListingReqModel?.searchText?.isAlphabeticalText() ??
                false))) {
      return Result.success(fetchAllocatedAccountListingOffline(
          accountListingReqModel: accountListingReqModel));
    }
    try {
      var valueCollectionStatus = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyCollectionStatus.toLowerCase()];
      var valueFilterByFE = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyFilterByFEAPI.toLowerCase()];
      var valueAgeing = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyAgeing.toLowerCase()];
      var valueRollRate = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyRollRate.toLowerCase()];
      var valueActions = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyActions.toLowerCase()];
      var valueFrequencyOfPayments = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyFrequencyOfPayments.toLowerCase()];
      var valueSortBy = accountListingReqModel
          ?.filterSortAttributes?[kMapKeySortBy.toLowerCase()];
      var valueSupervisorReferred = accountListingReqModel
          ?.filterSortAttributes?[kMapKeySupervisorReferred.toLowerCase()];
      var valueRiskRating = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyRiskRating.toLowerCase()];
      var isStage3contractValue = accountListingReqModel
          ?.additionalFilterAttributes?[kIsStage3contract];
      var isAgeing1FFValue =
          accountListingReqModel?.additionalFilterAttributes?[kIsAgeing1FF];
      var isAgeing2FFValue =
          accountListingReqModel?.additionalFilterAttributes?[kIsAgeing2FF];
      var isAgeing3FFValue =
          accountListingReqModel?.additionalFilterAttributes?[kIsAgeing3FF];
      var isAgeing412FFValue =
          accountListingReqModel?.additionalFilterAttributes?[kIsAgeing412FF];
      var isSettlementRequest = accountListingReqModel
          ?.additionalFilterAttributes?[kSettlementRequest];
      var isVisitRequest =
          accountListingReqModel?.additionalFilterAttributes?[kVisitRequests];
      var isRepoSuggested =
          accountListingReqModel?.additionalFilterAttributes?[kRepoSuggested];
      var isLegalSuggested =
          accountListingReqModel?.additionalFilterAttributes?[kLegalSuggested];

      if (valueCollectionStatus != null) {
        final splitNames = valueCollectionStatus.split(",");
        if (isVisitRequest ?? false) {
          splitNames.add(kVisitRequestsValue);
        }
        if (isSettlementRequest ?? false) {
          splitNames.add(kSettlementRequestValue);
        }
        if (isRepoSuggested ?? false) {
          splitNames.add(kRepoSuggestedValue);
        }
        if (isLegalSuggested ?? false) {
          splitNames.add(kLegalSuggested);
        }

        valueCollectionStatus = splitNames.join(",");
      } else {
        if (isVisitRequest ?? false) {
          valueCollectionStatus = kVisitRequestsValue;
        } else if (isSettlementRequest ?? false) {
          valueCollectionStatus = kSettlementRequestValue;
        } else if (isRepoSuggested ?? false) {
          valueCollectionStatus = kRepoSuggestedValue;
        } else if (isLegalSuggested ?? false) {
          valueCollectionStatus = kLegalSuggestedValue;
        }
      }
      var isLastCurrentMonthUnpaidValue = accountListingReqModel
          ?.additionalFilterAttributes?[kIsLastCurrentMonthUnpaid];
      var is3BrokenPTP =
          accountListingReqModel?.additionalFilterAttributes?[kIs3BrokenPTP];
      String? sortOrder = AllocatedAccountsConstants.sortOrderMap[valueSortBy];

      AllocatedAccountRespModel response =
          await _allocatedAccountApi.fetchAllocatedAccounts(
        pageNumber: accountListingReqModel?.pageNumber,
        pageSize: accountListingReqModel?.pageSize,
        calendarDate: accountListingReqModel?.calendarDate,
        userDateId: accountListingReqModel?.sapCode,
        collectionStatus: valueCollectionStatus,
        ageing: valueAgeing,
        rollRate: valueRollRate,
        actions: valueActions,
        filterByFE: valueFilterByFE,
        frequencyOfPayments: valueFrequencyOfPayments,
        riskRating: valueRiskRating,
        sortBy: valueSortBy,
        searchText: accountListingReqModel?.searchText,
        globalSearch: verifyVerticalGlobalSearch(
            isGlobalSearch: accountListingReqModel?.globalSearch ?? false),
        isStage3contract: isStage3contractValue,
        isAgeing1FF: isAgeing1FFValue,
        isAgeing2FF: isAgeing2FFValue,
        isAgeing3FF: isAgeing3FFValue,
        isAgeing412FF: isAgeing412FFValue,
        is3BrokenPTP: is3BrokenPTP,
        isLastCurrentMonthUnpaid: isLastCurrentMonthUnpaidValue,
        repoStock: accountListingReqModel?.repoStock,
        sortOrder: sortOrder,
        supervisorReferred: valueSupervisorReferred,
      );

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<AllocatedAccountEntity> accounts =
              mapAccountListingEntity(response.data?.allocatedAccounts ?? []);
          return Result.success(AllocatedAccountDataEntity(
              allocatedAccounts: accounts,
              totalCount: response.data?.totalCount));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  AllocatedAccountEntity? fetchAccountForSelectedHPA(String? hpaNumber) {
    List<AllocatedAccountDB> account = accountListingDbDataSource
        .fetchAccountListing(1, AllocatedAccountsConstants.kPageSize, {},
            searchText: hpaNumber);
    List<AllocatedAccountEntity> accountListEntity =
        mapAccountListingOfflineEntity(accountListing: account);
    return accountListEntity.isNotEmpty ? accountListEntity.first : null;
  }

  bool checkCalendarDateSame(String? calendarDate, DateTime? date) {
    return (calendarDate != null && calendarDate.isNotEmpty)
        ? date != null
            ? date.toLocal() ==
                    DateTimeHelper.getCalendarDateFromString(calendarDate)
                ? true
                : false
            : false
        : false;
  }

  bool hasLinkedLoan({required String hpaNumber, required String clusterId}) {
    if (CommonUtils.isUserHaveLimitedAccess()) {
      return false;
    }

    if (getLinkedLoanCountFromDB(hpaNumber: hpaNumber, clusterId: clusterId) ==
        0) {
      return false;
    }
    return true;
  }

  int getLinkedLoanCountFromDB({String? hpaNumber, String? clusterId}) {
    return _dbSource.getLinkedLoanCountFromAllocatedAccountDB(
        hpaNumber ?? "", clusterId ?? "");
  }

  List<AllocatedAccountEntity> mapAccountListingOfflineEntity(
      {required List<AllocatedAccountDB> accountListing,
      String? calendarDate}) {
    return accountListing
        .map(
          (account) => AllocatedAccountEntity(
              loanAccountNumber: account.hpaNumber,
              accountName: account.firstName.toString().isNotEmpty
                  ? '${account.firstName.toString()} ${(account.middleName ?? "")} ${account.lastName}'
                  : account.entityName ?? "",
              amount: CommonUtils.formatAmountWithCommas(account.amount ?? 0),
              currentDemand: account.currentDemand,
              riskType:
                  AllocatedAccountsUtils.getRiskType(account.riskRating ?? ""),
              dDate: account.dDate != null
                  ? DateFormat(DateTimeHelper.dateFormatDdMmmYyyy)
                      .format(account.dDate!.toLocal())
                  : "",
              ccReferred: account.ccReferred ?? false,
              openingDPD: account.openingDpd.toString(),
              currentDPD: account.currentDpd.toString(),
              lastEmiDate: account.lastEmiDate != null
                  ? DateFormat(DateTimeHelper.dateFormatDdMmmYyyy)
                      .format(account.lastEmiDate!)
                  : "",
              caseType: CaseType.values
                  .byName(account.accountStatus.toString().toLowerCase()),
              riskRatingText:
                  AllocatedAccountsUtils.getRiskType(account.riskRating ?? "")
                      .riskTypeText,
              riskRatingColor:
                  AllocatedAccountsUtils.getRiskType(account.riskRating ?? "")
                      .riskTypeColor,
              legalInitiated: account.legalInitiated,
              vehicleRegNumber: account.vehicleRegNumber,
              lineOfBusiness: account.lineOfBusiness,
              contractStatus: account.contractStatus,
              clusterId: account.clusterId,
              customerEmail: account.customerEmail,
              customerName: account.customerName,
              repoStatus: account.repoStatus,
              totalOverdue: account.totalOverdue,
              aic: account.aic,
              legalCharges: account.legalCharges,
              cashHandlingCharges: account.cashHandlingCharges,
              vehicleReleaseCharges: account.vehicleReleaseCharges,
              chequeReturnCharges: account.chequeReturnCharges,
              totalOutstanding: account.totalOutstanding,
              accountType: account.accountType,
              isIndividual: account.isIndividual,
              entityName: account.entityName,
              superVisorVisitStatus: account.superVisorVisitStatus,
              loanAccountBranchCode: account.loanAccountBranchCode,
              allocatedUser: true,
              isFollowup:
                  checkCalendarDateSame(calendarDate, account.followupDate),
              ptpDate: account.ptpDate,
              followupDate: account.followupDate,
              isCycleDue: checkCalendarDateSame(calendarDate, account.dDate),
              isPTP: checkCalendarDateSame(calendarDate, account.ptpDate),
              is3BrokenPTP: account.is3BrokenPTP,
              preApprovedSettlementOffer: account.preApprovedSettlementOffer,
              approvedSettlement: account.approvedSettlement,
              contactNumberList: account.contactNumberDBList
                  .map(
                    (e) => ContactNumberEntity(
                      id: e.primaryBorrowerContactNumberId,
                      type: e.primaryBorrowerContactNumberType,
                      isInvalidContactNumber: e.invalidContactNumber ?? true,
                      phoneNumber: e.contactNumber,
                      isMobileNo: e.isMobileNo,
                      isUnverified: e.isUnverified,
                    ),
                  )
                  .toList(),
              addressEntity: account.contactAddressDBList
                  .map(
                    (e) => AddressEntity(
                      primaryBorrowerAddressId: e.primaryBorrowerAddressId,
                      primaryBorrowerAddressType: e.primaryBorrowerAddressType,
                      addressLine1: e.addressLine1,
                      addressLine2: e.addressLine2,
                      addressLine3: e.addressLine3,
                      state: e.state,
                      city: e.city,
                      zipCode: e.zipCode,
                      isAddressValid: e.invalidAddress,
                    ),
                  )
                  .toList(),
              loanDetailsEntity: LoanDetailsEntity(
                hpa: account.loanDetails?.loanAccountNumber ?? "",
                installmentAmount: double.tryParse(
                    account.loanDetails?.nextInstallmentAmout.toString() ?? ""),
              ),
              vehicleDetailsEntity: CollateralDetailsEntity(
                  serialNumber: account.vehicleDetails?.serialNumber ?? "",
                  makeAndModel:
                      account.vehicleDetails?.vehicleMakeAndModel ?? "",
                  vehicleColor: account.vehicleDetails?.vehicleColor),
              srVisitReqStat: account.srVisitReqStat,
              srVisitStatusDspDate: account.srVisitStatusDspDate,
              srVisitStatusExpDate: account.srVisitStatusExpDate,
              nachOfflineStatus: account.nachOfflineStatus,
              isRepaymentAboveTwoLakh: account.isRepaymentAboveTwoLakh,
              aum: account.aum,
              openingAgeing: account.openingAgeing,
              currentAgeing: account.currentAgeing,
              penalCharges:
                  CommonUtils.formatAmountWithCommas(account.aic ?? 0)),
        )
        .toList();
  }

  List<AllocatedAccountEntity> mapAccountListingEntity(
      List<AllocatedAccountModel> accountListing) {
    return accountListing
        .map((account) => AllocatedAccountEntity(
            loanAccountNumber: account.loanAccountNumber,
            hasLinkedLoan: hasLinkedLoan(
                hpaNumber: account.loanAccountNumber,
                clusterId: account.clusterId ?? ""),
            accountName: account.firstName.toString().isNotEmpty
                ? (account.firstName.toString().trim() +
                    CommonUtils.appendLeadingSpace(
                        (account.middleName?.trim() ?? "")) +
                    CommonUtils.appendLeadingSpace(
                        account.lastName?.trim() ?? ""))
                : account.entityName ?? "",
            amount: CommonUtils.formatAmountWithCommas(
                (account.accountStatus.toString() == CaseType.dl.name.toUpperCase())
                    ? account.disposalLossAmount ?? 0
                    : account.overdueDemand ?? 0),
            currentDemand: account.currentDemand,
            riskType:
                AllocatedAccountsUtils.getRiskType(account.riskRating ?? ""),
            dDate: (account.accountStatus == CaseType.dl.name.toUpperCase())
                ? account.disposalLossDate ?? ""
                : account.accountStatus == CaseType.bd.name.toUpperCase()
                    ? account.badDebtDate ?? ""
                    : account.dueDate ?? "",
            ccReferred: account.isCCReferred ?? false,
            openingDPD: account.openingDPD,
            currentDPD: account.currentDPD,
            lastEmiDate:
                account.lastEMIDate != null ? account.lastEMIDate ?? "" : "",
            caseType: CaseType.values
                .byName(account.accountStatus.toString().toLowerCase()),
            riskRatingText:
                AllocatedAccountsUtils.getRiskType(account.riskRating ?? "")
                    .riskTypeText,
            riskRatingColor:
                AllocatedAccountsUtils.getRiskType(account.riskRating ?? "")
                    .riskTypeColor,
            allocatedUser: account.allocatedUser,
            isAllocatedToMyReportee: account.isAllocatedToMyReportee,
            aic: account.aic,
            legalCharges: account.legalCharges,
            vehicleReleaseCharges: account.vehicleReleaseCharges,
            chequeReturnCharges: account.chequeReturnCharges,
            totalOutstanding: account.totalOutstanding,
            accountType: account.accountType,
            isIndividual: account.isIndividual,
            isFollowup: account.isFollowup,
            isRepaymentAboveTwoLakh: account.isRepaymentAboveTwoLakh,
            aum: account.aum,
            isPTP: account.isPTP,
            isCycleDue: account.isCycleDue,
            entityName: account.entityName,
            clusterId: account.clusterId,
            loanAccountBranchCode: account.loanAccountBranchCode,
            is3BrokenPTP: account.is3BrokenPTP,
            customerEmail: account.customerEmail,
            contactNumberList: account.contactNumberList
                ?.map(
                  (e) => ContactNumberEntity(
                    id: e.primaryBorrowerContactNumberId,
                    type: e.primaryBorrowerContactNumberType,
                    isInvalidContactNumber: e.invalidContactNumber ?? true,
                    phoneNumber: e.contactNumber,
                    isMobileNo: e.isMobileNo,
                    isUnverified: e.isUnverified,
                  ),
                )
                .toList(),
            currentAgeing: account.currentAgeing.toString(),
            openingAgeing: account.openingAgeing.toString(),
            penalCharges: CommonUtils.formatAmountWithCommas(account.aic ?? 0),
            nachStatus: AccountDetailsAlertEntity(
                loanBankAccount: LoanBankAccount(nachStatus: account.nachStatus),
                alertType: AlertType.nachStatus,
                nachCurrentStatusTypes: _getNachType(account.nachStatus ?? ""))))
        .toList();
  }

  NachCurrentStatusTypes _getNachType(String currentNACHMandateStatus) {
    NachCurrentStatusTypes nachCurrentStatusTypes = NachCurrentStatusTypes.none;
    if (currentNACHMandateStatus.isNotEmpty) {
      switch (currentNACHMandateStatus.capitalizeWithLowercase()) {
        case kActive:
          nachCurrentStatusTypes = NachCurrentStatusTypes.active;
          break;
        case kInActive:
          nachCurrentStatusTypes = NachCurrentStatusTypes.inActive;
          break;
        case kDeclined:
          nachCurrentStatusTypes = NachCurrentStatusTypes.declined;
          break;
        case kPending:
          nachCurrentStatusTypes = NachCurrentStatusTypes.pending;
          break;
        case kRejected:
          nachCurrentStatusTypes = NachCurrentStatusTypes.rejected;
          break;
      }
    }
    return nachCurrentStatusTypes;
  }

  @override
  Future<bool> updateAllocatedAccounts(
      {required String hpaNumber,
      int? contactNumberId,
      bool? invalidContactNumberStatus,
      int? addressId,
      bool? invalidAddressStatus,
      String? superVisorVisitStatus}) async {
    return _dbSource.updateAllocatedAccounts(
        hpaNumber: hpaNumber,
        contactNumberId: contactNumberId,
        invalidContactNumberStatus: invalidContactNumberStatus,
        addressId: addressId,
        invalidAddressStatus: invalidAddressStatus,
        superVisorVisitStatus: superVisorVisitStatus);
  }
}
