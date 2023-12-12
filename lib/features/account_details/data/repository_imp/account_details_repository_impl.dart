import "package:database/leads/leads_database_connector.dart";

import "../../../../core/constants/app_constants.dart";
import "../datasource/remote/online_call_api.dart";
import "package:network/endpoints/common/error_response.dart";

import "../../domain/entities/contact_address_entity.dart";
import "../../domain/entities/collateral_details_entity.dart";
import "../../domain/entities/payment_history_entity.dart";
import "../../domain/entities/repayment_schedule_entity.dart";
import "../../../../core/constants/app_strings.dart";
import "../../domain/entities/bureau_history_entity.dart";
import "../../domain/entities/contact_number_entity.dart";
import "../../domain/entities/guarantor_entity.dart";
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
import "../../../../network/network_service.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../model/online_call_request_model.dart";
import "../model/online_call_response_model.dart";

import "../model/payment_history_request_model.dart";
import "../model/payment_history_response_model.dart";

class AccountDetailsRepositoryImpl extends AccountDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final AccountDetailsApi _accountDetailsApi;
  late final OnlineCallApi _onlineCallApi;

  AccountDetailsRepositoryImpl(
      {required this.networkInfo,
      required AccountDetailsApi? accountDetailsApi,
      required OnlineCallApi? onlineCallApi}) {
    _accountDetailsApi =
        accountDetailsApi ?? AccountDetailsApi(CollectionNetworkClient().dio);
    _onlineCallApi =
        onlineCallApi ?? OnlineCallApi(CollectionNetworkClient().dio);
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
              response.accountData?.accountDetails?.first ??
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
          firstName: accountDetailsData.primaryBorrower?.firstName ?? "",
          lastName: accountDetailsData.primaryBorrower?.lastName ?? "",
          middleName: accountDetailsData.primaryBorrower?.middleName ?? ""),
      borrowerDetailsEntity: borrower_details.BorrowerDetailsEntity(
        contactAddress: accountDetailsData.primaryBorrower?.contactAddress
            ?.map((e) => ContactAddressEntity(
                type: e.type,
                state: e.state,
                city: e.city,
                addressLine2: e.addressLine2,
                addressLine1: e.addressLine1,
                isAddressValid: e.isAddressValid))
            .toList(),
        contactNumbers: accountDetailsData.primaryBorrower?.contactNumber
            ?.map((e) => ContactNumberEntity(
                type: e.type,
                phoneNumber: e.phoneNumber,
                isContactNumberValid: e.isContactNumberValid))
            .toList(),
        isIndividual: accountDetailsData.primaryBorrower?.isIndividual ?? false,
        borrowerTitle: kBorrowerTitle,
        firstName: accountDetailsData.primaryBorrower?.firstName ?? "",
        middleName: accountDetailsData.primaryBorrower?.middleName ?? "",
        lastName: accountDetailsData.primaryBorrower?.lastName ?? "",
        fatherName: accountDetailsData.primaryBorrower?.fatherName ?? "",
        segment: accountDetailsData.primaryBorrower?.segment,
        segmentSubType: accountDetailsData.primaryBorrower?.segmentSubType,
        clusterId: accountDetailsData.primaryBorrower?.clusterId,
        constitution: accountDetailsData.primaryBorrower?.constitution,
        entityName: accountDetailsData.primaryBorrower?.entityName,
        representativeDesignation:
            accountDetailsData.primaryBorrower?.representativeDesignation,
        representativeEmailId:
            accountDetailsData.primaryBorrower?.representativeEmail,
        representativeName:
            accountDetailsData.primaryBorrower?.representativeName,
      ),
      coBorrowerEntity: accountDetailsData.coBorrowers
          ?.map((e) => CoBorrowerEntity(
              firstName: e.firstName,
              lastName: e.lastName,
              middleName: e.middleName,
              title: kCoBorrowerTitle,
              contactAddresses: e.contactAddress
                  ?.map((e) => ContactAddressEntity(
                      type: e.type,
                      state: e.state,
                      city: e.city,
                      addressLine2: e.addressLine2,
                      addressLine1: e.addressLine1))
                  .toList(),
              contactNumbers: e.contactNumber
                  ?.map((e) => ContactNumberEntity(
                      type: e.type, phoneNumber: e.phoneNumber))
                  .toList()))
          .toList(),
      guarantorEntity: accountDetailsData.guarantors
          ?.map((e) => GuarantorEntity(
              title: kGuarantorTitle,
              firstName: e.firstName,
              contactAddresses: e.contactAddress
                  ?.map((e) => ContactAddressEntity(
                      type: e.type,
                      state: e.state,
                      city: e.city,
                      addressLine2: e.addressLine2,
                      addressLine1: e.addressLine1))
                  .toList(),
              contactNumbers: e.contactNumber
                  ?.map((e) => ContactNumberEntity(
                      type: e.type, phoneNumber: e.phoneNumber))
                  .toList()))
          .toList(),
      loanDetailsEntity: accountDetailsData.loanDetails != null
          ? LoanDetailsEntity(
              repaymentScheduleEntity: accountDetailsData
                  .loanDetails?.repaymentSchedule
                  ?.map((e) => RepaymentScheduleEntity(
                      installmentNo: e.installmentNo,
                      installmentDate: e.installmentDate,
                      installmentAmount: e.installmentAmount))
                  .toList(),
              amountCollectedTillDate:
                  accountDetailsData.loanDetails?.amountCollectedTillDate,
              amountFinanced: accountDetailsData.loanDetails?.amountFinanced,
              aic: accountDetailsData.loanDetails?.aic,
              npaCategory: accountDetailsData.loanDetails?.npaCategory,
              peakAgeing: accountDetailsData.loanDetails?.peakAgeing,
              cashHandlingCharges:
                  accountDetailsData.loanDetails?.cashHandlingCharges,
              chequeReturnCharges:
                  accountDetailsData.loanDetails?.chequeReturnCharges,
              collectionPropensity:
                  accountDetailsData.loanDetails?.collectionPropensity,
              contractStatus: accountDetailsData.loanDetails?.contractStatus,
              contractType: accountDetailsData.loanDetails?.contractType,
              currentDPD: accountDetailsData.loanDetails?.currentDPD,
              deliquencyString:
                  accountDetailsData.loanDetails?.deliquencyString,
              disposalLossDate:
                  accountDetailsData.loanDetails?.disposalLossDate,
              dueDate: accountDetailsData.loanDetails?.dueDate,
              dueDay: accountDetailsData.loanDetails?.dueDay,
              frequency: accountDetailsData.loanDetails?.frequency,
              futureSOH: accountDetailsData.loanDetails?.futureSOH,
              instalmentType: accountDetailsData.loanDetails?.instalmentType,
              legalCharges: accountDetailsData.loanDetails?.legalCharges,
              lineOfBusiness: accountDetailsData.loanDetails?.lineOfBusiness,
              loanAmount: accountDetailsData.loanDetails?.loanAmount,
              loanDate: accountDetailsData.loanDetails?.loanDate,
              nextInstallmentAmount:
                  accountDetailsData.loanDetails?.nextInstallmentAmount,
              nextInstallmentDate:
                  accountDetailsData.loanDetails?.nextInstallmentDate,
              noOfInstallments:
                  accountDetailsData.loanDetails?.noOfInstallments,
              noOfInstallmentsPaid:
                  accountDetailsData.loanDetails?.noOfInstallmentsPaid,
              openingDPD: accountDetailsData.loanDetails?.openingDPD,
              rate: accountDetailsData.loanDetails?.loanRate != null
                  ? double.parse(accountDetailsData.loanDetails!.loanRate!)
                  : 0.0,
              tenure: accountDetailsData.loanDetails?.loanTenure,
              totalOverdue: accountDetailsData.loanDetails?.totalOverdue,
              vehicleReleaseCharges:
                  accountDetailsData.loanDetails?.vehicleReleaseCharges,
              hpa: accountDetailsData.loanAccountNumber,
              installmentAmount: 0.00,
              repoStatus: accountDetailsData.loanDetails?.repoStatus,
            )
          : null,
      linkedLoanEntity: accountDetailsData.linkedLoanDetails
          ?.map((e) => LinkedLoanEntity(
              noOfAccounts: e.noOfAccounts,
              caseCount: e.npcBdDlCaseCount,
              businessLine: e.businessLine,
              amountOverdue: e.amountOverdue))
          .toList(),
      bureauHistoryEntity: (accountDetailsData.bureauHistory != null &&
              accountDetailsData.bureauHistory?.offUsLastPaymentAmount !=
                  null &&
              accountDetailsData.bureauHistory?.productType != null)
          ? BureauHistoryEntity(
              productType: accountDetailsData.bureauHistory?.productType,
              bureauAddress: accountDetailsData.bureauHistory?.bureauAddress
                  ?.map((e) => ContactAddressEntity(
                        city: e.city,
                        addressLine1: e.addressLine1,
                        addressLine2: e.addressLine2,
                        state: e.state,
                      ))
                  .toList(),
              bureauContactDetails: accountDetailsData
                  .bureauHistory?.bureauContactDetails
                  ?.map((e) => ContactNumberEntity(
                      type: e.type, phoneNumber: e.phoneNumber))
                  .toList(),
              offUsDefaultDate:
                  accountDetailsData.bureauHistory?.offUsDefaultDate,
              offUsDefaultDPD:
                  accountDetailsData.bureauHistory?.offUsDefaultDPD,
              offUsLastPaymentAmount:
                  accountDetailsData.bureauHistory?.offUsLastPaymentAmount,
              offUsLastPaymentDate:
                  accountDetailsData.bureauHistory?.offUsLastPaymentDate,
              suitFiledAndWilfulDefaulter: accountDetailsData
                      .bureauHistory?.suitFiledAndWilfulDefaulter ??
                  false,
              writtenOff: accountDetailsData.bureauHistory?.writtenOff ?? false,
              bureauAsOnDate: accountDetailsData.bureauHistory?.bureauAsOnDate)
          : null,
      collateralDetailsEntity: accountDetailsData.vehicleDetails != null
          ? CollateralDetailsEntity(
              makeAndModel: accountDetailsData.vehicleDetails?.makeAndModel,
              rcUpdated: accountDetailsData.vehicleDetails?.rcUpdated,
              serialNumber: accountDetailsData.vehicleDetails?.serialNumber,
              vehicleColor: accountDetailsData.vehicleDetails?.vehicleColour,
              vehicleManufacturingYear: accountDetailsData
                  .vehicleDetails?.vehicleManufacturingYear
                  .toString())
          : null,
    );
  }

  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {String? customerNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return OnlineCallResponseModel();
    }
    try {
      LeadsDatabaseConnector databaseConnector =
          LeadsDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
      var list = databaseConnector.queryAllLeads();

      /// TODO Fetch Agent number from API and change this value
      var agentNumber = list.isNotEmpty ? list.first.mobileNumber : "";
      final OnlineCallRequestModel requestModel = OnlineCallRequestModel(
        agent_number:
            agentNumber.length == 10 ? "+91$agentNumber" : agentNumber,
        customer_number: customerNumber?.length == 10
            ? "+91${customerNumber ?? ""}"
            : customerNumber ?? "",
      );
      OnlineCallResponseModel response = await _onlineCallApi.requestOnlineCall(
          onlineCallRequestModel: requestModel);
      switch (checkResponseStatus(response.status ?? "".toLowerCase())) {
        case APIStatus.success:
          return response;
        case APIStatus.failure:
          return response;
      }
    } catch (e) {
      return OnlineCallResponseModel();
    }
  }

  @override
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory(
      {PaymentHistoryRequestModel? paymentHistoryRequestModel}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.success(PaymentHistoryEntity());
    }
    try {
      // PaymentHistoryResponseModel response =
      //     await _accountDetailsApi.fetchPaymentHistory(
      //         hpaNumber: paymentHistoryRequestModel?.hpaNumber ?? "");

      //TODO: uncomment above commented api call to verify api is working and also remove below mock response..
      PaymentHistoryResponseModel response = PaymentHistoryResponseModel(status: "success",
        paymentHistoryData: [PaymentHistoryData(
            currentNACHMandateStatus: false,
            paymentHistory: [
              PaymentsData(
                  mobileNo: "9845634567",
                  paymentMode: "Cash",
                  receiptNo: "1004260261",
                  amount: 15000.00,
                  paymentDate: "05 Feb 2023"
              ),
              PaymentsData(
                  mobileNo: "9445634564",
                  paymentMode: "Cash",
                  receiptNo: "1004260262",
                  amount: 25000.00,
                  paymentDate: "05 Jan 2023"
              ),
            ]
        )],);

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapPaymentHistoryEntity(
              response.paymentHistoryData?.first ?? PaymentHistoryData()));
        case APIStatus.failure:
          return Result.failure(ErrorResponse("", [""]));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  PaymentHistoryEntity mapPaymentHistoryEntity(
      PaymentHistoryData paymentHistoryData) {
    return PaymentHistoryEntity(
        lastReceiptIssuedMobileNo:
            paymentHistoryData.paymentHistory?.first.mobileNo,
        currentNACHMandateStatus:
            (paymentHistoryData.currentNACHMandateStatus ?? false)
                ? "Active"
                : "Inactive",
        payments: paymentHistoryData.paymentHistory
            ?.map((e) => PaymentHistoryItemEntity(
                receiptNo: e.receiptNo,
                paymentDate: e.paymentDate,
                paymentMode: e.paymentMode,
                amount: e.amount,
                mobileNo: e.mobileNo))
            .toList());
  }
}
