import "package:database/collection/data_sync/tables/allocated_account_db.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../domain/entities/account_details_alert_entity.dart";
import "../../domain/entities/contact_address_entity.dart";
import "../../domain/entities/collateral_details_entity.dart";
import "../../domain/entities/loan_bank_account_entity.dart";
import "../../domain/entities/location_history_entity.dart";
import "../../domain/entities/bureau_history_entity.dart";
import "../../domain/entities/guarantor_entity.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "../../domain/entities/loan_details_entity.dart";
import "../../domain/entities/vehicle_location_entity.dart";
import "../../presentation/account_details_constants.dart";
import "../datasource/remote/account_details_api.dart";
import "../model/account_details_request_model.dart";
import "../model/account_details_response_model.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/borrower_details_entity.dart" as borrower_details;
import "../../domain/entities/co_borrower_guarantor_entity.dart";
import "../../domain/entities/customer_details_entity.dart";
import "../../domain/repositories/account_details_repository.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../model/vehicle_location_history_response_model.dart";

class AccountDetailsRepositoryImpl extends AccountDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final AccountDetailsApi _accountDetailsApi;
  final AllocatedAccountsDbDataSource accountListingDbDataSource;

  AccountDetailsRepositoryImpl(
      {required this.networkInfo,
      required AccountDetailsApi? accountDetailsApi,
      required this.accountListingDbDataSource}) {
    _accountDetailsApi =
        accountDetailsApi ?? AccountDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<AccountDetailsEntity>> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel}) async {
    if (await networkInfo.isInternetAvailable() == false) {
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
    Map<String, String?>? query = {};
    List<AllocatedAccountDB> offlineAllocatedDbData = accountListingDbDataSource
        .fetchAccountListing(0, AllocatedAccountsConstants.kPageSize, query,
            searchText: accountDetailsRequestModel?.hpaNumber);
    final AccountDetailsData accountDetailsData = AccountDetailsData(
        coBorrowers: [],
        guarantors: [],
        primaryBorrower: PrimaryBorrower(
          isIndividual: offlineAllocatedDbData.first.isIndividual,
          firstName: offlineAllocatedDbData.first.firstName,
          middleName: offlineAllocatedDbData.first.middleName,
          contactAddress: offlineAllocatedDbData.first.contactAddressDBList
              .map((addressElement) => Address(
                    isAddressValid: addressElement.isValid,
                    type: addressElement.primaryBorrowerAddressType,
                    state: addressElement.state,
                    city: addressElement.city,
                    addressLine2: addressElement.addressLine2,
                    addressLine1: addressElement.addressLine1,
                    addressLine3: addressElement.addressLine3,
                    zipCode: addressElement.zipCode,
                  ))
              .toList(),
          contactNumber: offlineAllocatedDbData.first.contactNumberDBList
              .map((contactNumberElement) => ContactNumber(
                    isMobileNo: contactNumberElement.isMobileNo,
                    phoneNumber: contactNumberElement.contactNumber,
                    type: contactNumberElement.primaryBorrowerContactNumberType,
                    isContactNumberValid: contactNumberElement.isValid,
                    primaryBorrowerContactNumberId:
                        contactNumberElement.primaryBorrowerContactNumberId,
                  ))
              .toList(),
        ),
        loanDetails: LoanDetails(
          currentAgeing: int.parse(offlineAllocatedDbData.first.currentAgeing??""),
          openingAgeing: int.parse(offlineAllocatedDbData.first.openingAgeing??""),
          currentDPD: offlineAllocatedDbData.first.currentDpd.toString(),
          openingDPD: offlineAllocatedDbData.first.openingDpd.toString(),
          loanAccountNumber:
              offlineAllocatedDbData.first.loanDetails?.hpaNo ?? "",
          installmentAmount: offlineAllocatedDbData
              .first.loanDetails?.nextInstallmentAmout
              ?.toDouble(),
        ),
        vehicleDetails: VehicleDetails(
          makeAndModel:
              offlineAllocatedDbData.first.vehicleDetails?.vehicleMakeAndModel,
          serialNumber:
              offlineAllocatedDbData.first.vehicleDetails?.serialNumber,
          vehicleColour:
              offlineAllocatedDbData.first.vehicleDetails?.vehicleColor,
        ));
    if (offlineAllocatedDbData.isNotEmpty) {
      return AccountDetailsEntity(
        isOffline: true,
        isRepaymentAboveTwoLakh: accountDetailsData.isRepaymentAboveTwoLakh,
        srVisitReqStat: accountDetailsData.srVisitReqStat,
        srVisitStatusDspDate: DateTimeHelper.parseDate(
            accountDetailsData.srVisitStatusDspDate ?? ""),
        srVisitStatusExpDate: DateTimeHelper.parseDate(
            accountDetailsData.srVisitStatusExpDate ?? ""),
        customerDetailsEntity: CustomerDetailsEntity(),
        collateralDetailsEntity: CollateralDetailsEntity(
            vehicleColor: accountDetailsData.vehicleDetails?.vehicleColour,
            makeAndModel: accountDetailsData.vehicleDetails?.makeAndModel,
            serialNumber: accountDetailsData.vehicleDetails?.serialNumber),
        coBorrowerEntity: [],
        guarantorEntity: [],
        loanDetailsEntity: LoanDetailsEntity(
          currentAgeing: accountDetailsData.loanDetails?.currentAgeing??0,
          openingAgeing: accountDetailsData.loanDetails?.openingAgeing??0,
          currentDPD: accountDetailsData.loanDetails?.currentDPD??"",
          openingDPD: accountDetailsData.loanDetails?.openingDPD??"",
          hpa: accountDetailsData.loanDetails?.loanAccountNumber ?? "",
          installmentAmount: accountDetailsData.loanDetails?.installmentAmount
              ?.toInt()
              .toDouble(),
        ),
        borrowerDetailsEntity: borrower_details.BorrowerDetailsEntity(
          contactAddress: accountDetailsData.primaryBorrower?.contactAddress
              ?.map((e) => ContactAddressEntity(
                    type: e.type,
                    state: e.state,
                    city: e.city,
                    addressLine2: e.addressLine2,
                    addressLine1: e.addressLine1,
                    addressLine3: e.addressLine3,
                    isAddressValid: e.isAddressValid,
                    zipCode: e.zipCode,
                  ))
              .toList(),
          contactNumbers: accountDetailsData.primaryBorrower?.contactNumber
              ?.map(
                (e) => ContactNumberEntity(
                  id: e.primaryBorrowerContactNumberId,
                  type: e.type,
                  phoneNumber: e.phoneNumber,
                  isInvalidContactNumber: e.isContactNumberValid,
                  isUnverified: e.isUnverified,
                ),
              )
              .toList(),
          isIndividual:
              accountDetailsData.primaryBorrower?.isIndividual ?? false,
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
      );
    }
    return AccountDetailsEntity();
  }

  AccountDetailsEntity mapAccountDetailsEntity(
      AccountDetailsData accountDetailsData) {
    List<AccountDetailsAlertEntity> alerts = processAlerts(accountDetailsData);

    return AccountDetailsEntity(
      alerts: alerts,
      hpaNumber: accountDetailsData.loanAccountNumber,
      srVisitReqStat: accountDetailsData.srVisitReqStat,
      isRepaymentAboveTwoLakh: accountDetailsData.isRepaymentAboveTwoLakh,
      srVisitStatusDspDate: DateTimeHelper.parseDate(
          accountDetailsData.srVisitStatusDspDate ?? ""),
      srVisitStatusExpDate: DateTimeHelper.parseDate(
          accountDetailsData.srVisitStatusExpDate ?? ""),
      loanAccountBranchCode: accountDetailsData.loanAccountBranchCode,
      allocatedUser: accountDetailsData.allocatedUser,
      allocatedToCurrentUser: accountDetailsData.allocatedToCurrentUser,
      accountType: accountDetailsData.accountType,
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
                  addressLine3: e.addressLine3,
                  isAddressValid: e.isAddressValid,
                  zipCode: e.zipCode,
                ))
            .toList(),
        contactNumbers: accountDetailsData.primaryBorrower?.contactNumber
            ?.map(
              (e) => ContactNumberEntity(
                id: e.primaryBorrowerContactNumberId,
                type: e.type,
                phoneNumber: e.phoneNumber,
                isInvalidContactNumber: e.isContactNumberValid,
                isUnverified: e.isUnverified,
              ),
            )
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
              mobileNumber: e.mobileNumber,
              contactAddresses: e.contactAddress
                  ?.map((e) => ContactAddressEntity(
                        type: e.type,
                        state: e.state,
                        city: e.city,
                        addressLine2: e.addressLine2,
                        addressLine1: e.addressLine1,
                        addressLine3: e.addressLine3,
                        zipCode: e.zipCode,
                      ))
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
              middleName: e.middleName,
              lastName: e.lastName,
              mobileNumber: e.mobileNumber,
              contactAddresses: e.contactAddress
                  ?.map((e) => ContactAddressEntity(
                        type: e.type,
                        state: e.state,
                        city: e.city,
                        addressLine2: e.addressLine2,
                        addressLine1: e.addressLine1,
                        addressLine3: e.addressLine3,
                        zipCode: e.zipCode,
                      ))
                  .toList(),
              contactNumbers: e.contactNumber
                  ?.map((e) => ContactNumberEntity(
                      type: e.type, phoneNumber: e.phoneNumber))
                  .toList()))
          .toList(),
      loanDetailsEntity: accountDetailsData.loanDetails != null
          ? LoanDetailsEntity(
              amountCollectedTillDate:
                  accountDetailsData.loanDetails?.amountCollectedTillDate,
              amountFinanced: accountDetailsData.loanDetails?.amountFinanced,
              aic: accountDetailsData.loanDetails?.aic,
              npaCategory: accountDetailsData.loanDetails?.npaCategory,
              peakAgeing: accountDetailsData.loanDetails?.peakAgeing,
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
              aum: accountDetailsData.loanDetails?.aum,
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
              currentDemand: accountDetailsData.loanDetails?.currentDemand,
              overdueDemand: accountDetailsData.loanDetails?.overdueDemand,
              currentAgeing: accountDetailsData.loanDetails?.currentAgeing,
              openingAgeing: accountDetailsData.loanDetails?.openingAgeing,
              vehicleReleaseCharges:
                  accountDetailsData.loanDetails?.vehicleReleaseCharges,
              hpa: accountDetailsData.loanAccountNumber,
              installmentAmount:
                  accountDetailsData.loanDetails?.nextInstallmentAmount,
              repoStatus: accountDetailsData.loanDetails?.repoStatus,
              preApprovedSettlementOffer:
                  accountDetailsData.isPresettlementApproved,
              showLinkedLoanUpdates: accountDetailsData.showLinkedLoanUpdate,
              approvedSettlement: accountDetailsData.isSettlementApproved,
              legalInitiated: accountDetailsData.loanDetails?.legalInitiated)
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
                        addressLine3: e.addressLine3,
                        state: e.state,
                        zipCode: e.zipCode,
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
      locationHistoryEntity: accountDetailsData.locationHistory != null
          ? LocationHistoryEntity(
              lastVisitedAddress: LocationHistoryDetailsEntity(
                  contactAddress: accountDetailsData
                      .locationHistory?.lastVisitedAddress?.contactAddress,
                  latitude: accountDetailsData
                      .locationHistory?.lastVisitedAddress?.latitude,
                  longitude: accountDetailsData
                      .locationHistory?.lastVisitedAddress?.longitude),
              lastReceiptGenerationAddress: LocationHistoryDetailsEntity(
                  contactAddress: accountDetailsData.locationHistory
                      ?.lastReceiptGenerationAddress?.contactAddress,
                  latitude: accountDetailsData
                      .locationHistory?.lastReceiptGenerationAddress?.latitude,
                  longitude: accountDetailsData.locationHistory
                      ?.lastReceiptGenerationAddress?.longitude),
            )
          : null,
      fILocationHistory: accountDetailsData.fILocationHistory,
      loanBankAccountEntity: accountDetailsData.loanBankAccount != null
          ? LoanBankAccountEntity(
              loanBankAccountDetailsId:
                  accountDetailsData.loanBankAccount?.loanBankAccountDetailsId,
              loanAccountNumber:
                  accountDetailsData.loanBankAccount?.loanAccountNumber,
              customerType: accountDetailsData.loanBankAccount?.customerType,
              ifscCode: accountDetailsData.loanBankAccount?.ifscCode,
              accountHolderName:
                  accountDetailsData.loanBankAccount?.accountHolderName,
              bankAccountName:
                  accountDetailsData.loanBankAccount?.bankAccountName,
              bankAccountNumber:
                  accountDetailsData.loanBankAccount?.bankAccountNumber,
              bankAccountStatus:
                  accountDetailsData.loanBankAccount?.bankAccountStatus,
              bankAccountType:
                  accountDetailsData.loanBankAccount?.bankAccountType,
              nachStatus:
                  accountDetailsData.loanBankAccount?.nachStatus ?? kInActive)
          : null,
    );
  }

  List<AccountDetailsAlertEntity> processAlerts(
      AccountDetailsData accountDetailsData) {
    List<AccountDetailsAlertEntity> accountAlerts = [];

    if (accountDetailsData.isPresettlementApproved == true) {
      accountAlerts.add(AccountDetailsAlertEntity(
          status: true,
          date: accountDetailsData.settlementValidTill,
          alertType: AlertType.preApprovedSettlement));
    }

    if (accountDetailsData.isSettlementApproved == true) {
      accountAlerts.add(AccountDetailsAlertEntity(
          status: true,
          date: accountDetailsData.settlementValidTill,
          alertType: AlertType.settlement));
    }

    if (accountDetailsData.loanDetails?.legalInitiated == true) {
      accountAlerts.add(AccountDetailsAlertEntity(
          status: true,
          date: accountDetailsData.loanDetails?.legalInitiatedDate,
          alertType: AlertType.legalInitiated));
    }

    if (accountDetailsData.loanDetails?.repoStatus ==
        AccountDetailsConstant.kRepoRateR) {
      accountAlerts.add(AccountDetailsAlertEntity(
          status: true,
          date: accountDetailsData.loanDetails?.repossessionDate,
          alertType: AlertType.repossessStatus));
    }

    if (accountDetailsData.loanDetails?.aic != null &&
        (accountDetailsData.loanDetails?.aic ?? 0) > 0) {
      accountAlerts.add(AccountDetailsAlertEntity(
          status: true,
          amount: accountDetailsData.loanDetails?.aic,
          alertType: AlertType.aicPendingStatus));
    }

    if (accountDetailsData.linkedLoanDetails != null &&
        (accountDetailsData.linkedLoanDetails?.length ?? 0) > 0) {
      accountAlerts.add(AccountDetailsAlertEntity(
          status: accountDetailsData.showLinkedLoanUpdate,
          clusterId: accountDetailsData.primaryBorrower?.clusterId,
          hpaNumber: accountDetailsData.loanDetails?.loanAccountNumber,
          alertType: AlertType.linkedLoans));
    }
    if(accountDetailsData.vehicleDetails!.rcUpdated == false)
    {
      accountAlerts.add(AccountDetailsAlertEntity( status: true,alertType: AlertType.rcUpdateStatus));
    }

    String nachCurrentStatus =
        accountDetailsData.loanBankAccount?.nachStatus ?? kInActive;
    if (nachCurrentStatus.toLowerCase() == kInActive.toLowerCase() ||
        nachCurrentStatus.toLowerCase() == kPending.toLowerCase() ||
        nachCurrentStatus.toLowerCase() == kDeclined.toLowerCase()) {
      accountAlerts.add(AccountDetailsAlertEntity(
          status: true,
          nachCurrentStatusTypes: _getNachType(nachCurrentStatus),
          loanBankAccount: accountDetailsData.loanBankAccount,
          alertType: AlertType.nachStatus));
    }

    return accountAlerts;
  }

  NachCurrentStatusTypes _getNachType(String currentNACHMandateStatus) {
    NachCurrentStatusTypes nachCurrentStatusTypes = NachCurrentStatusTypes.none;
    if (currentNACHMandateStatus.isNotEmpty) {
      switch (currentNACHMandateStatus.capitalizeWithLowercase()) {
        case kActive:
          nachCurrentStatusTypes = NachCurrentStatusTypes.active;
          break;
        case kInActive:
          nachCurrentStatusTypes = NachCurrentStatusTypes.inActive;
          break;
        case kDeclined:
          nachCurrentStatusTypes = NachCurrentStatusTypes.declined;
          break;
        case kPending:
          nachCurrentStatusTypes = NachCurrentStatusTypes.pending;
          break;
        case kRejected:
          nachCurrentStatusTypes = NachCurrentStatusTypes.rejected;
          break;
      }
    }
    return nachCurrentStatusTypes;
  }

  @override
  Future<Result<VehicleLocationEntity>> fetchVehicleLocationHistory(
      {String? hpaNumber}) async {
    try {
      VehicleLocationHistoryResponseModel response = await _accountDetailsApi
          .fetchVehicleLocationHistory(hpaNumber: hpaNumber);

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapVehicleDetail(response.data));

        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  VehicleLocationEntity mapVehicleDetail(List<VehicleLocationDetails> data) {
    return VehicleLocationEntity(
      isLoading: false,
      vehicleLocationDetails: data
          .map((e) => VehicleLocationDetails(
                latitude: e.latitude,
                longitude: e.longitude,
                createdDt: e.createdDt,
              ))
          .toList(),
    );
  }
}
