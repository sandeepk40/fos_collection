import "package:database/leads/leads_database_connector.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../../account_details/data/datasource/remote/online_call_api.dart";
import "../../../account_details/data/model/online_call_request_model.dart";
import "../../../account_details/data/model/online_call_response_model.dart";
import "../../allocated_accounts_constants.dart";
import "../datasource/local/allocated_accounts_db_datasource.dart";
import "../datasource/remote/allocated_account_api.dart";
import "../model/allocated_account_resp_model.dart";
import "../../domain/entities/allocated_account_entity.dart";
import "../../domain/entities/allocated_account_request_entity.dart";
import "../../domain/repositories/allocated_accounts_repository.dart";
import "../../../allocated_accountsync/data/models/allocated_account_db.dart";
import "../../../../network/network_service.dart";
import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";

class AllocatedAccountsRepositoryImpl extends AllocatedAccountsRepository {
  final NetworkConnectivityInfo networkInfo;
  final AllocatedAccountsDbDataSource accountListingDbDataSource;
  late final AllocatedAccountApi _allocatedAccountApi;
  late final OnlineCallApi _onlineCallApi;

  AllocatedAccountsRepositoryImpl(
      {required this.networkInfo,
      required this.accountListingDbDataSource,
      AllocatedAccountApi? allocatedAccountApi,
      OnlineCallApi? onlineCallApi}) {
    _allocatedAccountApi = allocatedAccountApi ??
        AllocatedAccountApi(CollectionNetworkClient().dio);
    _onlineCallApi =
        onlineCallApi ?? OnlineCallApi(CollectionNetworkClient().dio);
  }

  AllocatedAccountDataEntity fetchAllocatedAccountListingOffline(
      {AllocatedAccountsReqEntity? accountListingReqModel}) {
    Map<String, String?>? query =
        accountListingReqModel?.filterSortAttributes?.cast<String, String?>();

    List<AllocatedAccountDB> accountList =
        accountListingDbDataSource.fetchAccountListing(
            accountListingReqModel?.pageNumber ?? 0,
            accountListingReqModel?.pageSize ??
                AllocatedAccountsConstants.kPageSize,
            query,
            searchText: accountListingReqModel?.searchText);

    List<AllocatedAccountEntity> accountListEntity =
        mapAccountListingOfflineEntity(accountList);
    return AllocatedAccountDataEntity(accountListEntity, accountList.length);
  }

  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel) async {
    if (await networkInfo.isConnected() == false) {
      return Result.success(fetchAllocatedAccountListingOffline(
          accountListingReqModel: accountListingReqModel));
    }
    try {
      var valueCollectionStatus = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyCollectionStatus];
      var valueAgeing =
          accountListingReqModel?.filterSortAttributes?[kMapKeyAgeing];
      var valueRollRate =
          accountListingReqModel?.filterSortAttributes?[kMapKeyRollRate];
      var valueActions =
          accountListingReqModel?.filterSortAttributes?[kMapKeyActions];
      var valueFrequencyOfPayments = accountListingReqModel
          ?.filterSortAttributes?[kMapKeyFrequencyOfPayments];
      var valueSortBy =
          accountListingReqModel?.filterSortAttributes?[kMapKeySortBy];
      var valueRiskRating =
          accountListingReqModel?.filterSortAttributes?[kMapKeyRiskRating];
      String? sortOrder = AllocatedAccountsConstants.sortOrderMap[valueSortBy];
      AllocatedAccountRespModel response =
          await _allocatedAccountApi.fetchAllocatedAccounts(
              pageNumber: accountListingReqModel?.pageNumber,
              pageSize: accountListingReqModel?.pageSize,
              collectionStatus: valueCollectionStatus,
              ageing: valueAgeing,
              rollRate: valueRollRate,
              actions: valueActions,
              frequencyOfPayments: valueFrequencyOfPayments,
              riskRating: valueRiskRating,
              sortBy: valueSortBy,
              searchText: accountListingReqModel?.searchText,
              globalSearch: accountListingReqModel?.globalSearch,
              sortOrder: sortOrder);

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<AllocatedAccountEntity> accounts =
              mapAccountListingEntity(response.data?.allocatedAccounts ?? []);
          return Result.success(
              AllocatedAccountDataEntity(accounts, response.data?.totalCount));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<AllocatedAccountEntity> mapAccountListingOfflineEntity(
      List<AllocatedAccountDB> accountListing) {
    return accountListing
        .map(
          (account) => AllocatedAccountEntity(
            loanAccountNumber: account.hpaNumber,
            accountName:
                '${account.firstName.toString()} ${(account.middleName ?? "")} ${account.lastName}',
            amount: CommonUtils.formatAmountWithCommas(account.amount),
            currentDemand:
                CommonUtils.formatAmountWithCommas(account.currentDemand ?? 0),
            riskType: CommonUtils.getRiskType(account.riskRating),
            dDate: account.dDate != null
                ? DateFormat(DateTimeHelper.dateFormat_ddMMMyyyy)
                    .format(account.dDate!)
                : "",
            ccReferred: account.ccReferred ?? false,
            openingDPD: account.openingDpd.toString(),
            currentDPD: account.currentDpd.toString(),
            lastEmiDate: account.lastEmiDate != null
                ? DateFormat(DateTimeHelper.dateFormat_ddMMMyyyy)
                    .format(account.lastEmiDate!)
                : "",
            caseType: CaseType.values.byName(account.accountStatus.toString()),
            riskRatingText:
                CommonUtils.getRiskType(account.riskRating).riskTypeText,
            riskRatingColor:
                CommonUtils.getRiskType(account.riskRating).riskTypeColor,
            legalInitiated: account.legalInitiated,
            vehicleRegNumber: account.vehicleRegNumber,
            lineOfBusiness: account.lineOfBusiness,
            contractStatus: account.contractStatus,
            clusterId: account.clusterId,
            customerEmail: account.customerEmail,
            customerName: account.customerName,
            repoStatus: account.repoStatus,
            totalOverdue: account.totalOverdue,
            contactNumberList: account.contactNumberDBList
                .map(
                  (e) => ContactNumberEntity(
                      primaryBorrowerContactNumberId:
                          e.primaryBorrowerContactNumberId,
                      primaryBorrowerContactNumberType:
                          e.primaryBorrowerContactNumberType,
                      contactNumber: e.contactNumber,
                      invalidContactNumber: e.invalidContactNumber),
                )
                .toList(),
            contactAddressList: account.contactAddressDBList
                .map(
                  (e) => ContactAddressEntity(
                      primaryBorrowerAddressId: e.primaryBorrowerAddressId,
                      primaryBorrowerAddressType: e.primaryBorrowerAddressType,
                      addressLine1: e.addressLine1,
                      addressLine2: e.addressLine2,
                      addressLine3: e.addressLine3,
                      state: e.state,
                      city: e.city),
                )
                .toList(),
          ),
        )
        .toList();
  }

  List<AllocatedAccountEntity> mapAccountListingEntity(
      List<AllocatedAccountModel> accountListing) {
    return accountListing
        .map((account) => AllocatedAccountEntity(
            loanAccountNumber: account.loanAccountNumber,
            accountName: account.firstName.toString() +
                    (account.middleName ?? "") +
                    account.lastName! ??
                "",
            amount: CommonUtils.formatAmountWithCommas(
                (account.accountStatus.toString() == CaseType.DL.name)
                    ? account.disposalLossAmount != null
                        ? account.disposalLossAmount ?? 0
                        : 0
                    : account.overdueDemand != null
                        ? account.overdueDemand ?? 0
                        : 0),
            currentDemand:
                CommonUtils.formatAmountWithCommas(account.currentDemand ?? 0),
            riskType: CommonUtils.getRiskType(account.riskRating ?? ""),
            dDate: (account.accountStatus == CaseType.DL.name)
                ? account.disposalLossDate != null
                    ? account.disposalLossDate ?? ""
                    : ""
                : account.accountStatus == CaseType.BD.name
                    ? account.badDebtDate != null
                        ? account.badDebtDate ?? ""
                        : ""
                    : account.dueDate != null
                        ? account.dueDate ?? ""
                        : "",
            ccReferred: account.isCCReferred ?? false,
            openingDPD: account.openingDPD,
            currentDPD: account.currentDPD,
            lastEmiDate:
                account.lastEMIDate != null ? account.lastEMIDate ?? "" : "",
            caseType: CaseType.values.byName(account.accountStatus.toString()),
            riskRatingText:
                CommonUtils.getRiskType(account.riskRating ?? "").riskTypeText,
            riskRatingColor:
                CommonUtils.getRiskType(account.riskRating ?? "").riskTypeColor,
            allocatedUser: account.allocatedUser,
            contactNumberList: account.contactNumberList
                ?.map((e) => ContactNumberEntity(
                    primaryBorrowerContactNumberId:
                        e.primaryBorrowerContactNumberId,
                    primaryBorrowerContactNumberType:
                        e.primaryBorrowerContactNumberType,
                    contactNumber: e.contactNumber,
                    invalidContactNumber: e.invalidContactNumber))
                .toList()))
        .toList();
  }

  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {String? customerNumber, String? agentNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return OnlineCallResponseModel();
    }
    try {
      final OnlineCallRequestModel requestModel = OnlineCallRequestModel(
        agent_number:
            agentNumber!.length == 10 ? "+91$agentNumber" : agentNumber,
        customer_number: customerNumber?.length == 10
            ? "+91${customerNumber ?? ""}"
            : customerNumber ?? "",
      );
      OnlineCallResponseModel response = await _onlineCallApi.requestOnlineCall(
          onlineCallRequestModel: requestModel);
      switch (checkResponseStatus(response.status ?? "".toLowerCase())) {
        case APIStatus.success:
          return response;
        case APIStatus.failure:
          return response;
      }
    } catch (e) {
      return OnlineCallResponseModel();
    }
  }
}
