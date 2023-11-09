import "package:fos_collection/features/account_details/domain/entities/collateral_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/repayment_schedule_entity.dart";

import "../../../../core/constants/app_strings.dart";
import "../../domain/entities/address_entity.dart";
import "../../domain/entities/bureau_history_entity.dart";
import "../../domain/entities/contact_number_entity.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "../../domain/entities/loan_details_entity.dart";
import "../datasource/remote/account_details_api.dart";
import "../model/account_details_request_model.dart";
import "../model/account_details_response_model.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/borrower_details_entity.dart" as borrower_details;
import "../../domain/entities/co_borrower_guarantor_entity.dart";
import "../../domain/entities/customer_details_entity.dart";
import "../../domain/repositories/account_details_repository.dart";
import "../../../../network/network_client.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class AccountDetailsRepositoryImpl extends AccountDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final AccountDetailsApi _accountDetailsApi;

  AccountDetailsRepositoryImpl(
      {required this.networkInfo, AccountDetailsApi? accountDetailsApi}) {
    _accountDetailsApi =
        accountDetailsApi ?? AccountDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<AccountDetailsEntity>> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.success(getAccountDetailsOffline(
          accountDetailsRequestModel: accountDetailsRequestModel));
    }
    try {
      AccountDetailsResponseModel response =
          await _accountDetailsApi.fetchAccountDetails(
              hpaNumber: accountDetailsRequestModel?.hpaNumber ?? "");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapAccountDetailsEntity(
              response.accountData.accountDetails?.first ??
                  AccountDetailsData()));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  AccountDetailsEntity getAccountDetailsOffline(
      {AccountDetailsRequestModel? accountDetailsRequestModel}) {
    return AccountDetailsEntity(
        isOffline: true,
        customerDetailsEntity:
            CustomerDetailsEntity()); //TODO get details from db source
  }

  AccountDetailsEntity mapAccountDetailsEntity(
      AccountDetailsData accountDetailsData) {
    return AccountDetailsEntity(
        hpaNumber: accountDetailsData.loanAccountNumber,
        isOffline: false,
        customerDetailsEntity: CustomerDetailsEntity(
            photo: accountDetailsData.primaryBorrower?.photo ?? "",
            clusterId: accountDetailsData.primaryBorrower?.clusterId ?? "",
            firstName: accountDetailsData.primaryBorrower?.fatherName ?? "",
            lastName: accountDetailsData.primaryBorrower?.lastName ?? "",
            middleName: accountDetailsData.primaryBorrower?.middleName ?? ""),
        // borrowerDetailsEntity: borrower_details.BorrowerDetailsEntity(
        //   isIndividual: accountDetailsData.primaryBorrower?.isIndividual ?? false,
        //   borrowerTitle: kBorrowerTitle,
        //   firstName: accountDetailsData.primaryBorrower?.firstName ?? "",
        //   middleName: accountDetailsData.primaryBorrower?.middleName ?? "",
        //   lastName: accountDetailsData.primaryBorrower?.lastName ?? "",
        //   fatherName: accountDetailsData.primaryBorrower?.fatherName ?? "",
        //   mobileNumber: accountDetailsData.primaryBorrower?.mobileNumber ?? "",
        //   altMobileNumber:
        //       accountDetailsData.primaryBorrower?.altMobileNumber ?? "",
        //   currentAddress: borrower_details.AddressEntity(
        //       addressLine1: accountDetailsData
        //               .primaryBorrower?.currentAddress?.addressLine1 ??
        //           "",
        //       addressLine2: accountDetailsData
        //               .primaryBorrower?.currentAddress?.addressLine2 ??
        //           "",
        //       city:
        //           accountDetailsData.primaryBorrower?.currentAddress?.city ?? "",
        //       state: accountDetailsData.primaryBorrower?.currentAddress?.state ??
        //           ""),
        //   permanentAddress: borrower_details.AddressEntity(
        //       addressLine1: accountDetailsData
        //               .primaryBorrower?.permanentAddress?.addressLine1 ??
        //           "",
        //       addressLine2: accountDetailsData
        //               .primaryBorrower?.permanentAddress?.addressLine2 ??
        //           "",
        //       city: accountDetailsData.primaryBorrower?.permanentAddress?.city ??
        //           "",
        //       state:
        //           accountDetailsData.primaryBorrower?.permanentAddress?.state ??
        //               ""),
        //   officeAddress: borrower_details.AddressEntity(
        //       addressLine1: accountDetailsData
        //               .primaryBorrower?.officeAddress?.addressLine1 ??
        //           "",
        //       addressLine2: accountDetailsData
        //               .primaryBorrower?.officeAddress?.addressLine2 ??
        //           "",
        //       city: accountDetailsData.primaryBorrower?.officeAddress?.city ?? "",
        //       state:
        //           accountDetailsData.primaryBorrower?.officeAddress?.state ?? ""),
        //   segment: accountDetailsData.primaryBorrower?.segment,
        //   segmentSubType: accountDetailsData.primaryBorrower?.segmentSubType,
        //   officePhoneNo: accountDetailsData.primaryBorrower?.officePhoneNo,
        //   clusterId: accountDetailsData.primaryBorrower?.clusterId,
        //   businessAddress: borrower_details.AddressEntity(
        //       addressLine1: accountDetailsData
        //               .primaryBorrower?.placeOfBusinessAddress?.addressLine1 ??
        //           "",
        //       addressLine2: accountDetailsData
        //               .primaryBorrower?.placeOfBusinessAddress?.addressLine2 ??
        //           "",
        //       city: accountDetailsData
        //               .primaryBorrower?.placeOfBusinessAddress?.city ??
        //           "",
        //       state: accountDetailsData
        //               .primaryBorrower?.placeOfBusinessAddress?.state ??
        //           ""),
        //   registeredAddress: borrower_details.AddressEntity(
        //       addressLine1: accountDetailsData
        //               .primaryBorrower?.registeredAddress?.addressLine1 ??
        //           "",
        //       addressLine2: accountDetailsData
        //               .primaryBorrower?.registeredAddress?.addressLine2 ??
        //           "",
        //       city: accountDetailsData.primaryBorrower?.registeredAddress?.city ??
        //           "",
        //       state:
        //           accountDetailsData.primaryBorrower?.registeredAddress?.state ??
        //               ""),
        //   constitution: accountDetailsData.primaryBorrower?.constitution,
        //   entityName: accountDetailsData.primaryBorrower?.entityName,
        //   representativeDesignation:
        //       accountDetailsData.primaryBorrower?.representativeDesignation,
        //   representativeEmailId:
        //       accountDetailsData.primaryBorrower?.representativeEmail,
        //   representativeMobileNo:
        //       accountDetailsData.primaryBorrower?.representativeMobileNo,
        //   representativeName:
        //       accountDetailsData.primaryBorrower?.representativeName,
        // ),
        // coBorrowerEntity: accountDetailsData.coBorrowers
        //     ?.map((e) => CoBorrowerGuarantorEntity(
        //         title: kCoBorrowerTitle,
        //         firstName: e.firstName,
        //         middleName: e.middleName,
        //         lastName: e.lastName,
        //         mobileNumber: e.mobileNumber,
        //         currentAddress: borrower_details.AddressEntity(
        //             addressLine1: e.currentAddress?.addressLine1,
        //             addressLine2: e.currentAddress?.addressLine2,
        //             city: e.currentAddress?.city,
        //             state: e.currentAddress?.state),
        //         permanentAddress: borrower_details.AddressEntity(
        //             addressLine1: e.permanentAddress?.addressLine1,
        //             addressLine2: e.permanentAddress?.addressLine2,
        //             city: e.permanentAddress?.city,
        //             state: e.permanentAddress?.state)))
        //     .toList(),
        // guarantorEntity: accountDetailsData.coBorrowers
        //     ?.map((e) => CoBorrowerGuarantorEntity(
        //         title: kGuarantorTitle,
        //         firstName: e.firstName,
        //         middleName: e.middleName,
        //         lastName: e.lastName,
        //         mobileNumber: e.mobileNumber,
        //         currentAddress: borrower_details.AddressEntity(
        //             addressLine1: e.currentAddress?.addressLine1,
        //             addressLine2: e.currentAddress?.addressLine2,
        //             city: e.currentAddress?.city,
        //             state: e.currentAddress?.state),
        //         permanentAddress: borrower_details.AddressEntity(
        //             addressLine1: e.permanentAddress?.addressLine1,
        //             addressLine2: e.permanentAddress?.addressLine2,
        //             city: e.permanentAddress?.city,
        //             state: e.permanentAddress?.state)))
        //     .toList(),
        loanDetailsEntity: LoanDetailsEntity(repaymentScheduleEntity: [
          RepaymentScheduleEntity(
              installmentNo: 1,
              installmentDate: "25 Oct 2022",
              installmentAmount: 1001)
        ]),
        linkedLoanEntity: accountDetailsData.linkedLoanDetails
            ?.map((e) => LinkedLoanEntity(
                noOfAccounts: e.noOfAccounts,
                caseCount: e.npcBdDlCaseCount,
                businessLine: e.businessLine,
                amountOverdue: e.amountOverdue))
            .toList(),
        bureauHistoryEntity: BureauHistoryEntity(
          productType: accountDetailsData.bureauHistory?.productType,
          bureauAddress: accountDetailsData.bureauHistory?.bureauAddress
              ?.map((e) => AddressEntity(
                    city: e.city,
                    addressLine1: e.addressLine1,
                    addressLine2: e.addressLine2,
                    state: e.state,
                  ))
              .toList(),
          bureauContactDetails: accountDetailsData
              .bureauHistory?.bureauContactDetails
              ?.map((e) =>
                  ContactNumberEntity(type: e.type, phoneNumber: e.phoneNumber))
              .toList(),
          offUsDefaultDate: accountDetailsData.bureauHistory?.offUsDefaultDate,
          offUsDefaultDPD: accountDetailsData.bureauHistory?.offUsDefaultDPD,
          offUsLastPaymentAmount:
              accountDetailsData.bureauHistory?.offUsLastPaymentAmount,
          offUsLastPaymentDate:
              accountDetailsData.bureauHistory?.offUsLastPaymentDate,
          suitFiledAndWilfulDefaulter:
              accountDetailsData.bureauHistory?.suitFiledAndWilfulDefaulter,
          writtenOff: accountDetailsData.bureauHistory?.writtenOff,
        ),
        collateralDetailsEntity: CollateralDetailsEntity(
            rcUpdated: true,
            serialNumber: "MH04HZ7466",
            vehicleColor: "White",
            vehicleManufacturingYear: "2016"));
  }
}
