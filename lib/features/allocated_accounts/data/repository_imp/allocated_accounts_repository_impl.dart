import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/error/collection_exception.dart';
import 'package:fos_collection/core/extensions/enum_extensions.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_accounts_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_account_response_model.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_accounts_request_model.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_accounts_response_model.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart';
import 'package:intl/intl.dart';
import 'package:network/utils/connectivity_info.dart';

class AllocatedAccountsRepositoryImpl extends AllocatedAccountsRepository {
  final AllocatedAccountsDataSource accountListingDataSource;
  final NetworkConnectivityInfo networkInfo;
  final AllocatedAccountsDbDataSource accountListingDbDataSource;
  int currentPage = 1;

  AllocatedAccountsRepositoryImpl({
    required this.accountListingDataSource,
    required this.networkInfo,
    required this.accountListingDbDataSource,
  });

  @override
  Future<Either<CollectionException, List<AllocatedAccountEntity>>>
      fetchAccountListing(
          {AllocatedAccountsReqModel? accountListingReqModel}) async {
    if (await networkInfo.isConnected == false) {
      return Right(getAccountListingOffline());
    }
    try {
      var listAccountsData = await accountListingDataSource.fetchAccountListing(
          accountListingReqModel: accountListingReqModel);
      List<AllocatedAccountEntity> listAccounts = [];
      listAccounts = listAccountsData.data != null
          ? mapAccountListingEntity(listAccountsData.data!.account)
          : [];
      return Right(listAccounts);
    } catch (e) {
      DioException exception = e as DioException;

      return Left(getServiceError(exception));
    }
  }

  CollectionException getServiceError(DioException exception) {
    String errCode = "";
    String errMsg = "";
    switch (exception.type) {
      case DioExceptionType.connectionError:
        errCode = "1001";
        errMsg = "Connection Error";
        break;
      case DioExceptionType.connectionTimeout:
        errCode = "1002";
        errMsg = "Connection Timeout";
        break;
      case DioExceptionType.receiveTimeout:
        errCode = "1003";
        errMsg = "Received Timeout Error";
        break;
      case DioExceptionType.sendTimeout:
        errCode = "1004";
        errMsg = "Send Timeout Error";
        break;
      case DioExceptionType.badResponse:
        errCode = "1005";
        errMsg = "Bad Response Error";
        break;
      case DioExceptionType.badCertificate:
        errCode = "1006";
        errMsg = "Bad Certificate Error";
        break;
      case DioExceptionType.unknown:
        errCode = "1007";
        errMsg = "Unknown Error";
        break;
    }

    return ServiceError(errCode, errMsg);
  }

  List<AllocatedAccountEntity> mapAccountListingEntity(
      List<AllocatedAccountModel> accountListing) {
    return accountListing
        .map((account) => AllocatedAccountEntity(
            loanAccountNumber: account.loanAccountNumber,
            accountName: account.firstName +
                (account.middleName ?? "") +
                account.lastName,
            amount: (account.accountStatus == CaseType.dl.name)
                ? account.disposalLossAmount ?? '0'
                : account.overdueDemand ?? '0',
            currentDemand: account.currentDemand,
            riskType: getRiskType(account.riskRating),
            dDate: (account.accountStatus == CaseType.dl.name)
                ? account.disposalLossDate != null
                    ? DateFormat('dd MMM yyyy').format(
                        DateTime.fromMicrosecondsSinceEpoch(
                            int.parse(account.disposalLossDate ?? '0') * 1000))
                    : ''
                : account.accountStatus == CaseType.bd.name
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
            lastEmiDate: account.lastEmiDate != null
                ? DateFormat('dd MMM yyyy').format(
                    DateTime.fromMicrosecondsSinceEpoch(int.parse(account.lastEmiDate ?? '0') * 1000))
                : "",
            caseType: CaseType.values.byName(account.accountStatus),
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
