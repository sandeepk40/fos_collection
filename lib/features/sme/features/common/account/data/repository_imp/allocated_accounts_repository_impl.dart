import "dart:convert";

import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:intl/intl.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../../../core/collection_enums.dart";
import "../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../core/extensions/enum_extensions.dart";
import "../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../core/utils/date_time_helper.dart";
import "../../../../../../../network/network_service.dart";
import "../../../../../../accounts/account_details/domain/entities/collateral_details_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/loan_details_entity.dart";
import "../../../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../../../common/account/utils/allocated_accounts_utils.dart";
import "../../domain/repositories/sme_allocated_accounts_repository.dart";
import "../datasource/remote/sme_allocated_account_api.dart";
import "../model/sme_allocated_account_resp_model.dart";

class SmeAllocatedAccountsRepositoryImpl
    extends SmeAllocatedAccountsRepository {
  final NetworkConnectivityInfo networkInfo;
  final SmeAllocatedAccountApi _smeAllocatedAccountApi;

  SmeAllocatedAccountsRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo,
      SmeAllocatedAccountApi? smeAllocatedAccountApi})
      : networkInfo = networkInfo ?? NetworkConnectivityInfo(),
        _smeAllocatedAccountApi = smeAllocatedAccountApi ??
            SmeAllocatedAccountApi(CollectionNetworkClient().dio);

  bool verifyVerticalGlobalSearch({required bool isGlobalSearch}) {
    if (CommonUtils.isUserHaveLimitedAccess()) {
      return false;
    }
    return isGlobalSearch;
  }

  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", ["No Internet Connection"]));
    }
    try {
      SmeAllocatedAccountRespModel response =
          await _smeAllocatedAccountApi.fetchAllocatedAccounts(
        pageNumber: accountListingReqModel?.pageNumber,
        pageSize: accountListingReqModel?.pageSize,
        userDateId: accountListingReqModel?.sapCode,
        searchText: accountListingReqModel?.searchText,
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
    return null;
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
      List<SmeAllocatedAccountModel> accountListing) {
    return accountListing
        .map((account) => AllocatedAccountEntity(
            loanAccountNumber: account.hpa,
            accountName: account.name ?? "",
            amount: CommonUtils.formatAmountWithCommas(
                double.parse(account.overDueDemand ?? "0")),
            currentDemand: double.parse(account.currentDueDemand ?? "0"),
            dDate: account.dueDate ?? "",
            openingDPD: account.openingDpd,
            currentDPD: account.currentDpd,
            contactNumberList: (account.contactNumber?.isNotEmpty ?? false)
                ? [
                    ContactNumberEntity(
                      id: 1,
                      isInvalidContactNumber: false,
                      phoneNumber: account.contactNumber,
                      isUnverified: false,
                    )
                  ]
                : []))
        .toList();
  }
}
