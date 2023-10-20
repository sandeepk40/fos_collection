import 'package:dartz/dartz.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/core/extensions/enum_extensions.dart';
import 'package:fos_collection/features/accounts/data/datasource/local/account_listing_db_datasource.dart';
import 'package:fos_collection/features/accounts/data/datasource/remote/account_listing_datasource.dart';
import 'package:fos_collection/features/accounts/data/model/account_listing_request_model.dart';
import 'package:fos_collection/features/accounts/data/model/account_listing_response_model.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';
import 'package:fos_collection/features/accounts/domain/repositories/account_listing_repository.dart';
import 'package:intl/intl.dart';
import 'package:network/utils/connectivity_info.dart';

class AccountListingRepositoryImpl extends AccountListingRepository {
  final AccountListingDataSource accountListingDataSource;
  final NetworkConnectivityInfo networkInfo;
  final AccountListingDbDataSource accountListingDbDataSource;
  int currentPage = 1;

  AccountListingRepositoryImpl({
    required this.accountListingDataSource,
    required this.networkInfo,
    required this.accountListingDbDataSource,
  });

  @override
  Future<Either<Failure, List<AccountListingEntity>>> fetchAccountListing(
      {AccountListingReqModel? accountListingReqModel}) async {
    if (await networkInfo.isConnected == false) {
      return Right(getAccountListingOffline());
    }
    try {
      var listAccountsData = await accountListingDataSource.fetchAccountListing(
          accountListingReqModel: accountListingReqModel);
      List<AccountListingEntity> listAccounts = [];
      listAccounts = listAccountsData.data != null
          ? mapAccountListingEntity(listAccountsData.data!.account)
          : [];
      return Right(listAccounts);
    } catch (e) {
      return Left(e as Failure);
    }
  }

  List<AccountListingEntity> mapAccountListingEntity(
      List<AccountListingItemModel> accountListing) {
    return accountListing
        .map((account) => AccountListingEntity(
            loanAccountNumber: account.loanAccountNumber,
            accountName: account.firstName +
                (account.middleName ?? "") +
                account.lastName,
            amount: (account.accountStatus == CaseType.dl.name)
                ? account.disposalLossAmount ?? 0
                : account.overdueDemand ?? 0,
            currentDemand: account.currentDemand,
            riskType: getRiskType(account.riskRating),
            dDate: (account.accountStatus == CaseType.dl.name)
                ? account.disposalLossDate != null
                    ? DateFormat('dd MMM yyyy').format(
                        DateTime.fromMicrosecondsSinceEpoch(
                            account.disposalLossDate! * 1000))
                    : ''
                : account.accountStatus == CaseType.bd.name
                    ? account.badDebtDate != null
                        ? DateFormat('dd MMM yyyy').format(
                            DateTime.fromMicrosecondsSinceEpoch(
                                account.badDebtDate! * 1000))
                        : ''
                    : account.dueDate != null
                        ? DateFormat('dd MMM yyyy').format(
                            DateTime.fromMicrosecondsSinceEpoch(
                                account.dueDate! * 1000))
                        : '',
            ccReffered: account.isCCReferred,
            openingDPD: account.openingDPD,
            currentDPD: account.currentDPD,
            lastEmiDate: account.lastEmiDate != null
                ? DateFormat('dd MMM yyyy').format(
                    DateTime.fromMicrosecondsSinceEpoch(account.lastEmiDate! * 1000))
                : "",
            caseType: CaseType.values.byName(account.accountStatus),
            riskRatingText: getRiskType(account.riskRating).riskTypeText,
            riskRatingColor: getRiskType(account.riskRating).riskTypeColor))
        .toList();
  }

  RiskTypeEnum getRiskType(int riskRating) {
    switch (riskRating) {
      case 1:
        return RiskTypeEnum.veryLowRisk;
      case 2:
        return RiskTypeEnum.lowRisk;
      case 3:
        return RiskTypeEnum.mediumRisk;
      case 4:
        return RiskTypeEnum.highRisk;
      case 5:
        return RiskTypeEnum.veryHighRisk;
      default:
        return RiskTypeEnum.none;
    }
  }

  List<AccountListingEntity> getAccountListingOffline() {
    List<AccountListingItemModel> list =
        accountListingDbDataSource.fetchAccountListing();
    List<AccountListingEntity> resultList = [];
    return resultList;
  }
}
