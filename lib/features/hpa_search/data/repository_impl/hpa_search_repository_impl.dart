import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../network/network_service.dart";
import "../../../allocated_accounts/data/datasource/remote/allocated_account_api.dart";
import "../../../allocated_accounts/data/model/allocated_account_resp_model.dart";
import "../../domain/entities/hpa_search_entity.dart";
import "../../domain/entities/hpa_search_request_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/hpa_search_repository.dart";

class HpaSearchRepositoryImpl extends HpaSearchRepository {
  final NetworkConnectivityInfo networkInfo;
  late final AllocatedAccountApi _allocatedAccountApi;

  HpaSearchRepositoryImpl(
      {required this.networkInfo, AllocatedAccountApi? allocatedAccountApi}) {
    _allocatedAccountApi = allocatedAccountApi ??
        AllocatedAccountApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<HpaSearchEntity>> searchHpaNumberAccount(
      HpaSearchRequesttEntity? hpaSearchRequesttEntity) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      AllocatedAccountRespModel response =
          await _allocatedAccountApi.fetchAllocatedAccounts(
        pageNumber: hpaSearchRequesttEntity?.pageNumber,
        pageSize: hpaSearchRequesttEntity?.pageSize,
        searchText: hpaSearchRequesttEntity?.searchText,
      );
      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<HpaSearchAccountEntity> accounts =
              mapAccountListingEntity(response.data?.allocatedAccounts ?? []);
          return Result.success(
              HpaSearchEntity(accounts, response.data?.totalCount));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<HpaSearchAccountEntity> mapAccountListingEntity(
      List<AllocatedAccountModel> accountListing) {
    return accountListing
        .map((account) => HpaSearchAccountEntity(
            loanAccountNumber: account.loanAccountNumber,
            accountType: account.accountType,
            allocatedUser: account.allocatedUser,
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
            riskRatingColor: CommonUtils.getRiskType(account.riskRating ?? "")
                .riskTypeColor))
        .toList();
  }
}
