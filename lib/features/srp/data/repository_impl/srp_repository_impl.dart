import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../network/network_service.dart";
import "../../../common/account/utils/allocated_accounts_utils.dart";
import "../../domain/entities/srp_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repository/srp_repository.dart";
import "../datasource/srp_api.dart";
import "../model/srp_response_model.dart";

class SRPRepositoryImpl extends SRPRepository {
  late final SRPApi _srpApi;
  final NetworkConnectivityInfo networkInfo;

  SRPRepositoryImpl({
    required this.networkInfo,
    SRPApi? srpApi,
  }) {
    _srpApi = srpApi ??
        SRPApi(
          CollectionNetworkClient().dio,
        );
  }
  @override
  Future<Result<SRPDataEntity>> fetchSRPAccounts() async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      SRPResponseModel response = await _srpApi.getSRPDetails();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.data != null) {
            final srpDataEntity = mapSRPDataEntity(response.data!);
            return Result.success(srpDataEntity);
          } else {
            return Result.apiFailure("No Data");
          }
        case APIStatus.failure:
          if (response.status == kInterceptorError) {
            return Result.failure(ErrorResponse(kStatusCode408, []));
          }
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  SRPDataEntity mapSRPDataEntity(SRPResponseDataModel srpResponseDataModel) {
    List<SRPDetailsEntity> srpDetailsEntity =
        srpResponseDataModel.srpAccountDetails?.map((e) {
              return SRPDetailsEntity(
                  address: e.address,
                  latLng: LatLng(
                    double.parse(e.latitude ?? "0"),
                    double.parse(e.longitude ?? "0"),
                  ),
                  srpAccountsListEntity:
                      getSRPAccountsListEntities(e.srpAccountList ?? []));
            }).toList() ??
            [];

    return SRPDataEntity(
        count: srpResponseDataModel.count?.toInt(),
        srpDetailsEntity: srpDetailsEntity);
  }

  List<SRPAccountsListEntity> getSRPAccountsListEntities(
      List<SRPAccountsListData> accountListData) {
    return accountListData.map((account) {
      return SRPAccountsListEntity(
          loanAccountNumber: account.loanAccountNumber,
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
          isPTP: account.isPTP,
          isCycleDue: account.isCycleDue,
          entityName: account.entityName,
          clusterId: account.clusterId,
          loanAccountBranchCode: account.loanAccountBranchCode,
          is3BrokenPTP: account.is3BrokenPTP,
          contactNumberList: account.contactNumberList?.map((e) {
                return ContactNumberEntity(
                    id: e.primaryBorrowerContactNumberId,
                    type: e.primaryBorrowerContactNumberType,
                    isInvalidContactNumber: e.invalidContactNumber ?? true,
                    phoneNumber: e.contactNumber,
                    isMobileNo: e.isMobileNo);
              }).toList() ??
              []);
    }).toList();
  }
}
