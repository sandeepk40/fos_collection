import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../../common/account/utils/allocated_accounts_utils.dart";
import "../datasource/remote/focus_allocated_account_api.dart";
import "../../domain/repositories/focus_allocated_accounts_repository.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";

class FocusAllocatedAccountsRepositoryImpl
    extends FocusAllocatedAccountsRepository {
  final NetworkConnectivityInfo networkInfo;
  final FocusAllocatedAccountApi _allocatedAccountApi;

  FocusAllocatedAccountsRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo,
      FocusAllocatedAccountApi? allocatedAccountApi})
      : networkInfo = networkInfo ?? NetworkConnectivityInfo(),
        _allocatedAccountApi = allocatedAccountApi ??
            FocusAllocatedAccountApi(CollectionNetworkClient().dio);

  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity accountListingReqModel) async {
    try {
      var valueCollectionStatus = accountListingReqModel
          .filterSortAttributes?[kMapKeyCollectionStatus.toLowerCase()];
      var valueFilterByFE = accountListingReqModel
          .filterSortAttributes?[kMapKeyFilterByFEAPI.toLowerCase()];
      var valueAgeing = accountListingReqModel
          .filterSortAttributes?[kMapKeyAgeing.toLowerCase()];
      var valueRollRate = accountListingReqModel
          .filterSortAttributes?[kMapKeyRollRate.toLowerCase()];
      var valueActions = accountListingReqModel
          .filterSortAttributes?[kMapKeyActions.toLowerCase()];
      var valueFrequencyOfPayments = accountListingReqModel
          .filterSortAttributes?[kMapKeyFrequencyOfPayments.toLowerCase()];
      var valueSortBy = accountListingReqModel
          .filterSortAttributes?[kMapKeySortBy.toLowerCase()];
      var valueSupervisorReferred = accountListingReqModel
          .filterSortAttributes?[kMapKeySupervisorReferred.toLowerCase()];
      var valueRiskRating = accountListingReqModel
          .filterSortAttributes?[kMapKeyRiskRating.toLowerCase()];
      var isStage3contractValue =
          accountListingReqModel.additionalFilterAttributes?[kIsStage3contract];
      var isAgeing1FFValue =
          accountListingReqModel.additionalFilterAttributes?[kIsAgeing1FF];
      var isAgeing2FFValue =
          accountListingReqModel.additionalFilterAttributes?[kIsAgeing2FF];
      var isAgeing3FFValue =
          accountListingReqModel.additionalFilterAttributes?[kIsAgeing3FF];
      var isAgeing412FFValue =
          accountListingReqModel.additionalFilterAttributes?[kIsAgeing412FF];
      var isSettlementRequest = accountListingReqModel
          .additionalFilterAttributes?[kSettlementRequest];
      var isVisitRequest =
          accountListingReqModel.additionalFilterAttributes?[kVisitRequests];
      var isRepoSuggested =
          accountListingReqModel.additionalFilterAttributes?[kRepoSuggested];
      var isLegalSuggested =
          accountListingReqModel.additionalFilterAttributes?[kLegalSuggested];
      var valueFocusCustomer = accountListingReqModel
          .filterSortAttributes?[kFocusCustomer.toLowerCase()];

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
          .additionalFilterAttributes?[kIsLastCurrentMonthUnpaid];
      var is3BrokenPTP =
          accountListingReqModel.additionalFilterAttributes?[kIs3BrokenPTP];
      String? sortOrder = AllocatedAccountsConstants.sortOrderMap[valueSortBy];
      AllocatedAccountRespModel response =
          await _allocatedAccountApi.fetchAllocatedAccounts(
        pageNumber: accountListingReqModel.pageNumber,
        pageSize: accountListingReqModel.pageSize,
        calendarDate: accountListingReqModel.calendarDate,
        userDateId: accountListingReqModel.sapCode,
        collectionStatus: valueCollectionStatus,
        ageing: valueAgeing,
        rollRate: valueRollRate,
        actions: valueActions,
        filterByFE: valueFilterByFE,
        focusFlag: valueFocusCustomer,
        frequencyOfPayments: valueFrequencyOfPayments,
        riskRating: valueRiskRating,
        sortBy: valueSortBy,
        searchText: accountListingReqModel.searchText,
        globalSearch: false,
        isStage3contract: isStage3contractValue,
        isAgeing1FF: isAgeing1FFValue,
        isAgeing2FF: isAgeing2FFValue,
        isAgeing3FF: isAgeing3FFValue,
        isAgeing412FF: isAgeing412FFValue,
        is3BrokenPTP: is3BrokenPTP,
        isLastCurrentMonthUnpaid: isLastCurrentMonthUnpaidValue,
        repoStock: accountListingReqModel.repoStock,
        sortOrder: sortOrder,
        supervisorReferred: valueSupervisorReferred,
      );
      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<AllocatedAccountEntity> accounts =
              mapAccountListingEntity(response.data?.allocatedAccounts ?? []);
          return Result.success(AllocatedAccountDataEntity(
              allocatedAccounts: accounts,
              totalCount: response.data?.totalCount,
              focusCustomerFilterList: response.data?.focusFlags));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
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

//implement when linked loan button required
  bool hasLinkedLoan({required String hpaNumber, required String clusterId}) {
    return false;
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
                (account.accountStatus.toString() ==
                        CaseType.dl.name.toUpperCase())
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
            openingAgeing: account.openingAgeing.toString(),
            currentAgeing: account.currentAgeing.toString(),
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
            focusCustomerTag: account.focusFlag,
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
                .toList()))
        .toList();
  }
}
