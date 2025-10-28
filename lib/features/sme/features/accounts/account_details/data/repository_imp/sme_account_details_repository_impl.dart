import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../network/network_service.dart";
import "../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/borrower_details_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/contact_address_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/customer_details_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/guarantor_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/loan_details_entity.dart";
import "../../domain/repositories/sme_account_details_repository.dart";
import "../datasource/remote/sme_account_details_api.dart";
import "../model/sme_account_details_request_model.dart";
import "../model/sme_account_details_response_model.dart";

class SmeAccountDetailsRepositoryImpl extends SmeAccountDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final SmeAccountDetailsApi _smeAccountDetailsApi;

  SmeAccountDetailsRepositoryImpl({
    required this.networkInfo,
    required SmeAccountDetailsApi? smeAccountDetailsApi,
  }) {
    _smeAccountDetailsApi = smeAccountDetailsApi ??
        SmeAccountDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<AccountDetailsEntity>> fetchAccountDetails(
      {SmeAccountDetailsRequestModel? accountDetailsRequestModel}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", []));
    }
    try {
      SmeAccountDetailsResponseModel response =
          await _smeAccountDetailsApi.fetchAccountDetails(
              hpaNumber: accountDetailsRequestModel?.hpaNumber ?? "");

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
              mapAccountDetailsEntity(response.accountData ?? AccountData()));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  AccountDetailsEntity mapAccountDetailsEntity(AccountData accountDetailsData) {
    return AccountDetailsEntity(
      hpaNumber: accountDetailsData.smeAccountDetails?.loanAccountNumber,
      customerDetailsEntity: CustomerDetailsEntity(),
      allocatedUser: accountDetailsData.smeAccountDetails?.allocatedUser,
      isOffline: false,
      borrowerDetailsEntity: BorrowerDetailsEntity(
          mobileNumber:
              accountDetailsData.smeAccountDetails?.borrowerMobileNumber,
          isSmeAccount: true,
          fatherName: accountDetailsData.smeCustomerDetails?.borrowFathersName,
          firstName: accountDetailsData.smeCustomerDetails?.customerName,
          clusterId: accountDetailsData.smeAccountDetails?.clusterIdHostCif,
          entityName: accountDetailsData.smeAccountDetails?.borrowerEntityName,
          constitution:
              accountDetailsData.smeAccountDetails?.borrowerConstitution,
          contactAddress: [
            if (accountDetailsData
                    .smeCustomerDetails?.borrowerAddress?.isNotEmpty ??
                false)
              ContactAddressEntity(
                  addressIndex: 1,
                  type: kPermanentAddressType,
                  addressLine1:
                      accountDetailsData.smeCustomerDetails?.borrowerAddress),
            if (accountDetailsData
                    .smeCustomerDetails?.borrowBusinessAddress?.isNotEmpty ??
                false)
              ContactAddressEntity(
                  addressIndex: 2,
                  type: kOfficeAddressType,
                  addressLine1: accountDetailsData
                      .smeCustomerDetails?.borrowBusinessAddress),
            if (accountDetailsData
                    .smeCustomerDetails?.borrowRegisteredAddress?.isNotEmpty ??
                false)
              ContactAddressEntity(
                  addressIndex: 3,
                  type: kCurrentAddressType,
                  addressLine1: accountDetailsData
                      .smeCustomerDetails?.borrowRegisteredAddress),
          ],
          officePhoneNo:
              accountDetailsData.smeCustomerDetails?.borrowOfficeNumber,
          representativeName:
              accountDetailsData.smeCustomerDetails?.borrowRepresentativeName,
          representativeDesignation: accountDetailsData
              .smeCustomerDetails?.borrowRepresentativeDesignation,
          representativeEmailId: accountDetailsData
              .smeCustomerDetails?.borrowRepresentativeEmailId,
          segment:
              accountDetailsData.smeCustomerDetails?.borrowCustomerSegmentation,
          segmentSubType: accountDetailsData
              .smeCustomerDetails?.borrowCustomerSubSegmentation,
          permanentAddress: ContactAddressEntity(
            addressLine1:
                accountDetailsData.smeCustomerDetails?.borrowRegisteredAddress,
          ),
          officeAddress: ContactAddressEntity(
            addressLine1:
                accountDetailsData.smeCustomerDetails?.borrowBusinessAddress,
          ),
          contactNumbers: [
            if (accountDetailsData
                    .smeAccountDetails?.borrowerMobileNumber?.isNotEmpty ??
                false)
              ContactNumberEntity(
                  id: 0,
                  type: kPrimaryNumber,
                  isInvalidContactNumber: false,
                  isUnverified: false,
                  phoneNumber: accountDetailsData
                      .smeAccountDetails?.borrowerMobileNumber,
                  isMobileNo: true),
          ]),
      coBorrowerEntity: [
        CoBorrowerEntity(
          title: kCoBorrowerTitle,
          firstName: accountDetailsData.smeCustomerDetails?.coBorrowName,
          contactNumbers: [
            ContactNumberEntity(
                id: 1,
                phoneNumber: accountDetailsData
                    .smeCustomerDetails?.coBorrowerMobileNumber,
                isMobileNo: true)
          ],
          contactAddresses: [
            ContactAddressEntity(
                addressIndex: 1,
                addressLine1: accountDetailsData
                    .smeCustomerDetails?.coBorrowCurrentAddress,
                type: kCurrentAddressType),
            ContactAddressEntity(
                addressIndex: 2,
                addressLine1: accountDetailsData
                    .smeCustomerDetails?.coBorrowPermanentAddress,
                type: kPermanentAddressType),
          ],
          currentAddress: ContactAddressEntity(
              addressLine1:
                  accountDetailsData.smeCustomerDetails?.coBorrowCurrentAddress,
              type: kCurrentAddressType),
          permanentAddress: ContactAddressEntity(
              addressLine1: accountDetailsData
                  .smeCustomerDetails?.coBorrowPermanentAddress,
              type: kPermanentAddressType),
          mobileNumber:
              accountDetailsData.smeCustomerDetails?.coBorrowerMobileNumber,
        ),
      ],
      guarantorEntity: [
        GuarantorEntity(
          title: kGuarantorTitle,
          firstName: accountDetailsData.smeCustomerDetails?.guarantorBorrowName,
          contactNumbers: [
            ContactNumberEntity(
                id: 1,
                phoneNumber: accountDetailsData
                    .smeCustomerDetails?.guarantorMobileNumber,
                isMobileNo: true)
          ],
          contactAddresses: [
            ContactAddressEntity(
                addressIndex: 1,
                addressLine1: accountDetailsData
                    .smeCustomerDetails?.guarantorCurrentAddress,
                type: kCurrentAddressType),
            ContactAddressEntity(
                addressIndex: 2,
                addressLine1: accountDetailsData
                    .smeCustomerDetails?.guarantorPermanentAddress,
                type: kPermanentAddressType),
          ],
          currentAddress: ContactAddressEntity(
              addressLine1: accountDetailsData
                  .smeCustomerDetails?.guarantorCurrentAddress,
              type: kCurrentAddressType),
          permanentAddress: ContactAddressEntity(
              addressLine1: accountDetailsData
                  .smeCustomerDetails?.guarantorPermanentAddress,
              type: kPermanentAddressType),
          mobileNumber:
              accountDetailsData.smeCustomerDetails?.guarantorMobileNumber,
        ),
      ],
      loanDetailsEntity: accountDetailsData.smeLoanPerformance != null
          ? LoanDetailsEntity(
              amountCollectedTillDate: double.parse(accountDetailsData
                          .smeLoanPerformance
                          ?.amountCollectedTillDate
                          ?.isNotEmpty ??
                      false
                  ? accountDetailsData
                          .smeLoanPerformance?.amountCollectedTillDate ??
                      "0"
                  : "0"),
              aic: double.parse(
                  accountDetailsData.smeLoanPerformance?.aic?.isNotEmpty ??
                          false
                      ? accountDetailsData.smeLoanPerformance?.aic ?? "0"
                      : "0"),
              npaCategory: accountDetailsData.smeAccountDetails?.npaCategory,
              peakAgeing: int.parse(accountDetailsData
                          .smeAccountDetails?.peakAgeing?.isNotEmpty ??
                      false
                  ? accountDetailsData.smeAccountDetails?.peakAgeing ?? "0"
                  : "0"),
              chequeReturnCharges: double.parse(accountDetailsData
                          .smeLoanPerformance
                          ?.chequeReturnCharges
                          ?.isNotEmpty ??
                      false
                  ? accountDetailsData
                          .smeLoanPerformance?.chequeReturnCharges ??
                      "0"
                  : "0"),
              contractStatus:
                  accountDetailsData.smeAccountDetails?.contractStatus,
              contractType: accountDetailsData.smeAccountDetails?.contractType,
              currentDPD: accountDetailsData.smeAccountDetails?.currentDpd
                      ?.toString() ??
                  "0",
              deliquencyString:
                  accountDetailsData.smeLoanPerformance?.delinquencyStringLast6,
              disposalLossDate:
                  accountDetailsData.smeLoanPerformance?.disposalLossDate,
              dueDate: stripTimeFromDate(
                  accountDetailsData.smeAccountDetails?.dueDate ?? ""),
              dueDay: stripTimeFromDate(
                  accountDetailsData.smeAccountDetails?.dueDay ?? ""),
              frequency: accountDetailsData.smeAccountDetails?.frequency,
              lineOfBusiness:
                  accountDetailsData.smeAccountDetails?.lineOfBusiness,
              loanAmount:
                  (accountDetailsData.smeAccountDetails?.loanAmount ?? 0)
                      .toDouble(),
              loanDate: stripTimeFromDate(
                  accountDetailsData.smeAccountDetails?.loanDate ?? ""),
              nextInstallmentAmount: (accountDetailsData
                          .smeAccountDetails?.nextInstallmentAmount ??
                      0)
                  .toDouble(),
              nextInstallmentDate: stripTimeFromDate(
                  accountDetailsData.smeAccountDetails?.nextInstallmentDate ??
                      ""),
              noOfInstallments: int.parse(accountDetailsData.smeAccountDetails
                          ?.numberOfInstallments?.isNotEmpty ??
                      false
                  ? accountDetailsData
                          .smeAccountDetails?.numberOfInstallments ??
                      "0"
                  : "0"),
              noOfInstallmentsPaid: int.parse(accountDetailsData
                          .smeLoanPerformance?.noInstallmentPaid?.isNotEmpty ??
                      false
                  ? accountDetailsData.smeLoanPerformance?.noInstallmentPaid ??
                      "0"
                  : "0"),
              openingDPD:
                  (accountDetailsData.smeAccountDetails?.openingDpd ?? 0)
                      .toString(),
              totalOverdue: double.parse(accountDetailsData
                          .smeAccountDetails?.totalOverdueAmount?.isNotEmpty ??
                      false
                  ? accountDetailsData.smeAccountDetails?.totalOverdueAmount ??
                      "0"
                  : "0"),
              currentDemand: double.parse(accountDetailsData
                          .smeAccountDetails?.currentDemand?.isNotEmpty ??
                      false
                  ? accountDetailsData.smeAccountDetails?.currentDemand ?? "0"
                  : "0"),
              overdueDemand: double.parse(accountDetailsData
                          .smeAccountDetails?.overdueDemand?.isNotEmpty ??
                      false
                  ? accountDetailsData.smeAccountDetails?.overdueDemand ?? "0"
                  : "0"),
              hpa: accountDetailsData.smeAccountDetails?.loanAccountNumber,
              installmentAmount: (accountDetailsData
                          .smeAccountDetails?.nextInstallmentAmount ??
                      0)
                  .toDouble(),
              aum: double.parse(accountDetailsData.smeAccountDetails
                          ?.aumAssetUnderManagement?.isNotEmpty ??
                      false
                  ? accountDetailsData
                          .smeAccountDetails?.aumAssetUnderManagement ??
                      "0"
                  : "0"),
            )
          : null,
    );
  }

  String stripTimeFromDate(String date) {
    return date.split("T").first;
  }
}
