import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/extensions/enum_extensions.dart';
import 'package:fos_collection/core/utils/common_utils.dart';
import 'package:fos_collection/core/utils/date_time_helper.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:intl/intl.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import 'package:network/repository/models/result.dart';
import 'package:network/utils/connectivity_info.dart';

class AllocatedAccountsRepositoryImpl extends AllocatedAccountsRepository {
  final NetworkConnectivityInfo networkInfo;
  final AllocatedAccountsDbDataSource accountListingDbDataSource;
  late final AllocatedAccountApi _allocatedAccountApi;

  AllocatedAccountsRepositoryImpl(
      {required this.networkInfo,
      required this.accountListingDbDataSource,
      AllocatedAccountApi? allocatedAccountApi}) {
    _allocatedAccountApi =
        allocatedAccountApi ?? AllocatedAccountApi(DioClient().dio);
  }

  AllocatedAccountDataEntity fetchAllocatedAccountListingOffline(
      {AllocatedAccountsReqEntity? accountListingReqModel}) {

    Map<String, String?>? query = accountListingReqModel?.filterSortAttributes?.cast<String, String?>();

    List<AllocatedAccountDB> accountList =
        accountListingDbDataSource.fetchAccountListing(
            accountListingReqModel?.pageNumber ?? 0,
            accountListingReqModel?.pageSize ?? AllocatedAccountsConstants.kPageSize,
            query
        );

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
          var hasCollectionStatus =  accountListingReqModel?.filterSortAttributes?.containsKey('CollectionStatus');
          String? valueCollectionStatus;
          if(hasCollectionStatus ?? false){
            valueCollectionStatus = accountListingReqModel?.filterSortAttributes!['CollectionStatus'];
          }

          var hasAgeing =  accountListingReqModel?.filterSortAttributes?.containsKey('Ageing');
          String? valueAgeing;
          if(hasAgeing ?? false){
            valueAgeing = accountListingReqModel?.filterSortAttributes!['Ageing'];
          }


          var hasRollRate =  accountListingReqModel?.filterSortAttributes?.containsKey('Rollrate');
          String? valueRollRate;
          if(hasRollRate ?? false){
            valueRollRate = accountListingReqModel?.filterSortAttributes!['Rollrate'];
          }

          var hasActions =  accountListingReqModel?.filterSortAttributes?.containsKey('Actions');
          String? valueActions;
          if(hasActions ?? false){
            valueActions = accountListingReqModel?.filterSortAttributes!['Actions'];
          }

          var hasFrequencyOfPayments =  accountListingReqModel?.filterSortAttributes?.containsKey('frequencyOfPayments');
          String? valueFrequencyOfPayments;
          if(hasFrequencyOfPayments ?? false){
            valueFrequencyOfPayments = accountListingReqModel?.filterSortAttributes!['frequencyOfPayments'];
          }

          var haSortBy =  accountListingReqModel?.filterSortAttributes?.containsKey('sortBy');
          String? valueSortBy;
          if(haSortBy ?? false){
            valueSortBy = accountListingReqModel?.filterSortAttributes!['sortBy'];
          }

        AllocatedAccountRespModel response =
        await _allocatedAccountApi.fetchAllocatedAccounts(
            pageNumber: accountListingReqModel?.pageNumber,
            pageSize: accountListingReqModel?.pageSize,
            collectionStatus: valueCollectionStatus,
            ageing: valueAgeing,
            rollRate: valueRollRate,
            actions: valueActions,
            frequencyOfPayments:valueFrequencyOfPayments,
            sortBy: valueSortBy,
            searchText: accountListingReqModel?.searchText
        );

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<AllocatedAccountEntity> accounts =
              mapAccountListingEntity(response.data.allocatedAccounts ?? []);
          return Result.success(
              AllocatedAccountDataEntity(accounts, response.data.totalCount));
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
        .map((account) => AllocatedAccountEntity(
            loanAccountNumber: account.hpaNumber,
            accountName:
                '${account.firstName.toString()} ${(account.middleName ?? "")} ${account.lastName}',
            amount: account.amount.toStringAsFixed(0),
            currentDemand: account.currentDemand?.toStringAsFixed(0),
            riskType: CommonUtils.getRiskType(account.riskRating),
            dDate: account.dDate != null
                ? DateFormat(DateTimeHelper.dateFormat_ddMMMyyyy)
                    .format(account.dDate!)
                : '',
            ccReferred: account.ccReferred ?? false,
            openingDPD: account.openingDpd.toString(),
            currentDPD: account.currentDpd.toString(),
            lastEmiDate: account.lastEmiDate != null
                ? DateFormat(DateTimeHelper.dateFormat_ddMMMyyyy)
                    .format(account.lastEmiDate!)
                : '',
            caseType: CaseType.values.byName(account.accountStatus.toString()),
            riskRatingText:
                CommonUtils.getRiskType(account.riskRating).riskTypeText,
            riskRatingColor:
                CommonUtils.getRiskType(account.riskRating).riskTypeColor))
        .toList();
  }

  List<AllocatedAccountEntity> mapAccountListingEntity(
      List<AllocatedAccountModel> accountListing) {
    return accountListing
        .map((account) => AllocatedAccountEntity(
            loanAccountNumber: account.loanAccountNumber,
            accountName: account.firstName.toString() +
                (account.middleName ?? "") +
                account.lastName,
            amount: CommonUtils.formatAmountWithCommas((account.accountStatus.toString() == CaseType.DL.name)
                ? account.disposalLossAmount != null
                    ? account.disposalLossAmount ?? 0
                    : 0
                : account.overdueDemand != null
                    ? account.overdueDemand ?? 0
                    : 0),
            currentDemand: CommonUtils.formatAmountWithCommas(account.currentDemand ?? 0),
            riskType: CommonUtils.getRiskType(account.riskRating),
            dDate: (account.accountStatus == CaseType.DL.name)
                ? account.disposalLossDate != null
                    ? account.disposalLossDate ?? ''
                    : ''
                : account.accountStatus == CaseType.BD.name
                    ? account.badDebtDate != null
                        ? account.badDebtDate ?? ''
                        : ''
                    : account.dueDate != null
                        ? account.dueDate ?? ''
                        : '',
            ccReferred: account.isCCReferred ?? false,
            openingDPD: account.openingDPD,
            currentDPD: account.currentDPD,
            lastEmiDate:
                account.lastEMIDate != null ? account.lastEMIDate ?? '' : "",
            caseType: CaseType.values.byName(account.accountStatus.toString()),
            riskRatingText:
                CommonUtils.getRiskType(account.riskRating).riskTypeText,
            riskRatingColor:
                CommonUtils.getRiskType(account.riskRating).riskTypeColor))
        .toList();
  }
}
