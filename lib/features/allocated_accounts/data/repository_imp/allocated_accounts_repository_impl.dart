import 'package:dio/dio.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/extensions/enum_extensions.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:intl/intl.dart';
import 'package:network/repository/models/result.dart';
import 'package:network/utils/connectivity_info.dart';

class AllocatedAccountsRepositoryImpl extends AllocatedAccountsRepository {
  final NetworkConnectivityInfo networkInfo;
  final AllocatedAccountsDbDataSource accountListingDbDataSource;
  late final AllocatedAccountApi _allocatedAccountApi;

  AllocatedAccountsRepositoryImpl({
    required this.networkInfo,
    required this.accountListingDbDataSource,
    AllocatedAccountApi? allocatedAccountApi
  }) {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://localhost:3000/",
        responseType: ResponseType.json,
      ),
    );
    dio.options.baseUrl = "http://localhost:3000/";
    _allocatedAccountApi = allocatedAccountApi ?? AllocatedAccountApi(dio);
  }

  AllocatedAccountDataEntity fetchAllocatedAccountListingOffline(
      {AllocatedAccountsReqEntity? accountListingReqModel}) {
    List<AllocatedAccountDB>  accountList = accountListingDbDataSource.fetchAccountListing(
        accountListingReqModel?.pageNumber ?? 0,
        accountListingReqModel?.pageSize ?? 10);
    List<AllocatedAccountEntity> accountListEntity = mapAccountListingOfflineEntity(accountList);
    return AllocatedAccountDataEntity(accountListEntity, null);
  }

  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      {AllocatedAccountsReqEntity? accountListingReqModel}) async {
    if (await networkInfo.isConnected() == true) {
      return Result.success(fetchAllocatedAccountListingOffline(
          accountListingReqModel: accountListingReqModel));
    }
    try {
      AllocatedAccountRespModel response = await _allocatedAccountApi
          .fetchAllocatedAccounts();
      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<AllocatedAccountEntity> accounts = mapAccountListingEntity(
              response.data.allocatedAccounts);
          return Result.success(AllocatedAccountDataEntity(
              accounts, response.data.totalCount));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } on Exception catch (e) {
      return Result.apiFailure(e);
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<AllocatedAccountEntity> mapAccountListingOfflineEntity(
      List<AllocatedAccountDB> accountListing) {
    return accountListing
        .map((account) =>
        AllocatedAccountEntity(
            loanAccountNumber: account.hpaNumber,
            accountName: account.firstName.toString() +
                (account.middleName ?? "") +
                account.lastName,
            amount: account.amount.toString(),
            currentDemand: account.currentDemand.toString(),
            riskType: getRiskType(account.riskRating),
            dDate: account.dDate.toString(),
            ccReferred: account.ccReferred,
            openingDPD: account.openingDpd.toString(),
            currentDPD: account.currentDpd.toString(),
            lastEmiDate: account.lastEmiDate.toString(),
            caseType: CaseType.values.byName(account.accountStatus.toString()),
            riskRatingText: getRiskType(account.riskRating).riskTypeText,
            riskRatingColor: getRiskType(account.riskRating).riskTypeColor))
        .toList();
  }

  List<AllocatedAccountEntity> mapAccountListingEntity(
      List<AllocatedAccountModel> accountListing) {
    return accountListing
        .map((account) =>
        AllocatedAccountEntity(
            loanAccountNumber: account.loanAccountNumber,
            accountName: account.firstName.toString() +
                (account.middleName ?? "") +
                account.lastName,
            amount: (account.accountStatus.toString() == CaseType.DL.name)
                ? account.disposalLossAmount ?? '0'
                : account.overdueDemand ?? '0',
            currentDemand: account.currentDemand,
            riskType: getRiskType(account.riskRating),
            dDate: (account.accountStatus == CaseType.DL.name)
                ? account.disposalLossDate != null
                ? DateFormat('dd MMM yyyy').format(
                DateTime.fromMicrosecondsSinceEpoch(
                    int.parse(account.disposalLossDate ?? '0') * 1000))
                : ''
                : account.accountStatus == CaseType.BD.name
                ? account.badDebtDate != null
                ? DateFormat('dd MMM yyyy').format(
                DateTime.fromMicrosecondsSinceEpoch(
                    int.parse(account.badDebtDate ?? '0') * 1000))
                : ''
                : account.dueDate != null
                ? DateFormat('dd MMM yyyy').format(
                DateTime.fromMicrosecondsSinceEpoch(
                    int.parse(account.dueDate ?? '0') * 1000))
                : '',
            ccReferred: account.isCCReferred,
            openingDPD: account.openingDPD,
            currentDPD: account.currentDPD,
            lastEmiDate: account.lastEMIDate != null
                ? DateFormat('dd MMM yyyy').format(
                DateTime.fromMicrosecondsSinceEpoch(
                    int.parse(account.lastEMIDate ?? '0') * 1000))
                : "",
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

  List<AllocatedAccountEntity> getAccountListingOffline() {
    // AllocatedAccountsResponseModel list =
    //     accountListingDbDataSource.fetchAccountListing();
    List<AllocatedAccountEntity> resultList = [];
    return resultList;
  }
}
