import 'package:dio/dio.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/extensions/enum_extensions.dart';
import 'package:fos_collection/core/utils/date_time_helper.dart';
import 'package:fos_collection/core/utils/network_helper.dart';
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
    // _allocatedAccountApi = allocatedAccountApi ?? AllocatedAccountApi(DioHelper.getDioClient());
  }

  AllocatedAccountDataEntity fetchAllocatedAccountListingOffline(
      {AllocatedAccountsReqEntity? accountListingReqModel}) {

    Map<String, dynamic>? query = {};

    if(accountListingReqModel?.searchText?.isNotEmpty ?? true ){
      query.putIfAbsent("searchText",accountListingReqModel?.searchText as Function());
    }

    if(accountListingReqModel?.sortOrder?.isNotEmpty ?? true){
      query.putIfAbsent("sortOrder", accountListingReqModel?.sortOrder as Function());
    }

    if(accountListingReqModel?.sortBy?.isNotEmpty ?? true){
      query.putIfAbsent("sortBy", accountListingReqModel?.sortBy as Function());
    }

    if(accountListingReqModel?.collectionStatus?.isNotEmpty ?? true){
      query.putIfAbsent("collectionStatus", accountListingReqModel?.collectionStatus as Function());
    }

    if(accountListingReqModel?.collectionStatus?.isNotEmpty ?? true){
      query.putIfAbsent("collectionStatus", accountListingReqModel?.collectionStatus as Function());
    }

    if(accountListingReqModel?.collectionStatus?.isNotEmpty ?? true){
      query.putIfAbsent("collectionStatus", accountListingReqModel?.collectionStatus as Function());
    }

    if(accountListingReqModel?.rollRate?.isNotEmpty ?? true){
      query.putIfAbsent("rollRate", accountListingReqModel?.rollRate as Function());
    }

    if(accountListingReqModel?.actions?.isNotEmpty ?? true){
      query.putIfAbsent("actions", accountListingReqModel?.actions as Function());
    }

    if(accountListingReqModel?.frequencyOfPayments?.isNotEmpty ?? true){
      query.putIfAbsent("frequencyOfPayments", accountListingReqModel?.frequencyOfPayments as Function());
    }

    List<AllocatedAccountDB> accountList =
        accountListingDbDataSource.fetchAccountListing(
            accountListingReqModel?.pageNumber ?? 0,
            accountListingReqModel?.pageSize ?? 10,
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
    AllocatedAccountRespModel response =
        await _allocatedAccountApi.fetchAllocatedAccounts();
    switch (checkResponseStatus(response.status)) {
      case APIStatus.success:
        List<AllocatedAccountEntity> accounts =
            mapAccountListingEntity(response.data.allocatedAccounts ?? []);
        return Result.success(
            AllocatedAccountDataEntity(accounts, response.data.totalCount));
      case APIStatus.failure:
        return Result.failure(response.errorResponse);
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
            riskType: getRiskType(account.riskRating),
            dDate: account.dDate != null
                ? DateFormat('dd MMM yyyy').format(account.dDate!)
                : '',
            ccReferred: account.ccReferred,
            openingDPD: account.openingDpd.toString(),
            currentDPD: account.currentDpd.toString(),
            lastEmiDate: account.lastEmiDate != null
                ? DateFormat('dd MMM yyyy').format(account.lastEmiDate!)
                : '',
            caseType: CaseType.values.byName(account.accountStatus.toString()),
            riskRatingText: getRiskType(account.riskRating).riskTypeText,
            riskRatingColor: getRiskType(account.riskRating).riskTypeColor))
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
            amount: (account.accountStatus.toString() == CaseType.DL.name)
                ? account.disposalLossAmount != null
                    ? account.disposalLossAmount!.toStringAsFixed(0)
                    : "0"
                : account.overdueDemand != null
                    ? account.overdueDemand!.toStringAsFixed(0)
                    : "0",
            currentDemand: account.currentDemand?.toStringAsFixed(0),
            riskType: getRiskType(account.riskRating),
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
            ccReferred: account.isCCReferred,
            openingDPD: account.openingDPD,
            currentDPD: account.currentDPD,
            lastEmiDate:
                account.lastEMIDate != null ? account.lastEMIDate ?? '' : "",
            caseType: CaseType.values.byName(account.accountStatus.toString()),
            riskRatingText: getRiskType(account.riskRating).riskTypeText,
            riskRatingColor: getRiskType(account.riskRating).riskTypeColor))
        .toList();
  }

  RiskType getRiskType(String riskRating) {
    switch (riskRating) {
      case 'Very Low Risk':
        return RiskType.veryLowRisk;
      case 'Low Risk':
        return RiskType.lowRisk;
      case 'Medium Risk':
        return RiskType.mediumRisk;
      case 'High Risk':
        return RiskType.highRisk;
      case 'Very High Risk':
        return RiskType.veryHighRisk;
      default:
        return RiskType.none;
    }
  }
}
