import "dart:async";

import "package:collection/collection.dart";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:database/collection/data_sync/sme_ptp_mom_master_data_db_source_impl.dart";
import "package:database/collection/undeposited_payments/undeposited_payments_db_source_impl.dart";
import "package:dls/assets/app_asset.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:image_picker/image_picker.dart";
import "package:intl/intl.dart";
import "package:network/assets/constants.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";
import "../../../../../../../core/collection_enums.dart";
import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../core/utils/user_session_info.dart";
import "../../../../../../../network/network_service.dart";
import "../../../../../../accounts/account_details/data/model/account_details_request_model.dart";
import "../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../../../common/master_config.dart";
import "../../../../../../common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../../../../../common/services/domain/repository/remote_config_repository.dart";
import "../../../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../../../common/user_location/data/local/user_location_db_data_source.dart";
import "../../../../../../data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "../../../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../../../../data_sync/inbound/domain/repository/config_master_data_repository.dart";
import "../../../../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../../../../disposition/record_ptp/data/datasource/remote/undeposited_payments_api.dart";
import "../../../../../../disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "../../../../../../disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "../../../../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../../../../../core/utils/date_time_helper.dart"
    as date_time_helper;
import "../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../disposition/record_ptp/domain/entities/undeposited_payments_entity.dart";
import "../../../../../../disposition/record_ptp/domain/repositories/undeposited_payments_repository.dart";
import "../../../../accounts/account_details/data/datasource/remote/sme_account_details_api.dart";
import "../../../../accounts/account_details/data/model/sme_account_details_request_model.dart";
import "../../../../accounts/account_details/data/repository_imp/sme_account_details_repository_impl.dart";
import "../../../../accounts/account_details/domain/repositories/sme_account_details_repository.dart";
import "../../data/repository_impl/sme_record_ptp_repository_impl.dart";
import "../../data/repository_impl/sme_record_ptp_repository_manager_impl.dart";
import "../../domain/repositories/sme_record_ptp_repository.dart";
import "../../domain/repositories/sme_record_ptp_repository_manager.dart";

part "sme_record_ptp_event.dart";

part "sme_record_ptp_state.dart";

class SmeRecordPtpAlert extends Equatable {
  final AppAsset? image;
  final String title;
  final String description;
  final bool isPopToPrevious;

  const SmeRecordPtpAlert({
    required this.image,
    required this.title,
    required this.description,
    this.isPopToPrevious = true,
  });

  SmeRecordPtpAlert copyWith() {
    return SmeRecordPtpAlert(
      image: image,
      title: title,
      description: description,
      isPopToPrevious: isPopToPrevious,
    );
  }

  @override
  List<Object?> get props => [image, title, description, isPopToPrevious];
}

class SmeRecordPtpBloc extends Bloc<SmeRecordPtpEvent, SmeRecordPtpDataState> {
  late SmeRecordPtpRepositoryManager smeRecordPtpMomRepository;
  late SMEPTPMOMMasterDataRepository masterDataRepository;
  late AllocatedAccountsRepository allocatedAccountsRepository;
  late SmeAccountDetailsRepository accountDetailsRepository;
  late UnDepositedPaymentsRepository unDepositedPaymentsRepository;
  late Storage storage;
  RecordPtpEntity recordPtpMomEntity = RecordPtpEntity(isSme: true);
  List<UnDepositedPaymentsEntity> unDepositedPaymentsListEntity = [];
  PtpMomFieldError? fieldError;
  UserInfoEntity? userInfoEntity;
  int counter = 0;
  late SystemStatusManager systemStatusManager;
  late ConfigMasterDataRepository configMasterDataRepository;
  late UserLocationDbDataSourceImpl userLocationDbDataSourceImpl;
  late RemoteConfigRepository remoteConfigRepository;

  SmeRecordPtpBloc({
    SmeRecordPtpRepositoryManager? smeRecordPtpMomRepository,
    SMEPTPMOMMasterDataRepository? masterDataRepositoryObj,
    AllocatedAccountsRepository? allocatedAccountsRepository,
    SmeAccountDetailsRepository? accountDetailsRepository,
    UnDepositedPaymentsRepository? unDepositedPaymentsRepository,
    SystemStatusManager? systemStatusManager,
    Storage? storage,
    UserLocationDbDataSourceImpl? userLocationDbDataSourceImpl,
    ConfigMasterDataRepository? configMasterDataRepository,
    RemoteConfigRepository? remoteConfigRepository,
  }) : super(SmeRecordPtpDataState()) {
    userInfoEntity = UserSessionInfo().userInfoEntity;
    state.userInfoEntity = userInfoEntity;
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    masterDataRepository = masterDataRepositoryObj ??
        SMEPTPMOMMasterDataRepositoryImpl(
            dataSource: SMEPTPMOMMasterDataDBSourceImpl(
                buildNumber: databaseSchemaVersion));
    this.smeRecordPtpMomRepository = smeRecordPtpMomRepository ??
        SmeRecordPtpRepositoryManagerImpl(
            networkInfo: NetworkConnectivityInfo(),
            recordPtpMomApi: RecordPtpApi(CollectionNetworkClient().dio));
    this.accountDetailsRepository = accountDetailsRepository ??
        SmeAccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            smeAccountDetailsApi:
                SmeAccountDetailsApi(CollectionNetworkClient().dio));
    this.unDepositedPaymentsRepository = unDepositedPaymentsRepository ??
        UnDepositedPaymentsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            dataSource: UnDepositedPaymentsDbDataSourceImpl(
                buildNumber: databaseSchemaVersion),
            unDepositedPaymentsApi:
                UnDepositedPaymentsApi(CollectionNetworkClient().dio));
    this.storage = storage ?? Storage.localManager;
    this.userLocationDbDataSourceImpl =
        userLocationDbDataSourceImpl ?? UserLocationDbDataSourceImpl();

    this.systemStatusManager = systemStatusManager ??
        SystemStatusManagerImpl(
            completeRequestList: [
              RestrictionType.mobileData,
              RestrictionType.airplane,
              RestrictionType.gps,
              RestrictionType.autoTimeZone
            ],
            mandatoryRequestList: [
              RestrictionType.mobileData,
              RestrictionType.airplane,
              RestrictionType.gps,
              RestrictionType.autoTimeZone
            ],
            carrierInfo: CarrierInfo(),
            connectivityHelper: ConnectivityHelperImpl(
                connectivity: Connectivity(),
                platformWrapper: SystemPlatformWrapper()),
            locationHelper: LocationHelperImpl(
                locationProvider: LocationProviderImpl(
                    geoLocatorWrapper: GeoLocatorWrapper())),
            dateTimeHelper: DateTimeHelperImpl(
                timeZoneProvider: DateTimeZoneProviderImpl(
                    platformWrapper: SystemPlatformWrapper(),
                    datetimeSettingWrapper: DatetimeSettingWrapper())));
    this.configMasterDataRepository =
        configMasterDataRepository ?? ConfigMasterDataRepositoryImpl();
    this.remoteConfigRepository =
        remoteConfigRepository ?? RemoteConfigRepositoryImpl();
    on<RecordPtpFieldChangeEvent>(_getFieldChange);
    on<RecordPtpFieldSubmitEvent>(_onCheckAllDeniedRestriction);
    on<GetAllocatedAccountEvent>(_getAllocatedAccounts);
    on<UpdateAddContactAddressEvent>(_updateAddAddress);
    on<RecordPtpCollectPaymentProceedEvent>(_collectPaymentProceed);
    on<RecordPtpFieldConfirmEvent>(_onRecordPtpFieldConfirmEvent);
    on<RecordPtpFieldSkipEvent>(_onRecordPtpFieldSkipEvent);
  }

  FutureOr<void> _onRecordPtpFieldConfirmEvent(RecordPtpFieldConfirmEvent event,
      Emitter<SmeRecordPtpDataState> emit) async {
    initiateRequestState(emit);
    await _submitButtonClicked(emit, allowLinkedLoanDisposition: true);
  }

  FutureOr<void> _onRecordPtpFieldSkipEvent(RecordPtpFieldSkipEvent event,
      Emitter<SmeRecordPtpDataState> emit) async {
    initiateRequestState(emit);
    await _submitButtonClicked(emit);
  }

  FutureOr<void> _updateAddAddress(UpdateAddContactAddressEvent event,
      Emitter<SmeRecordPtpDataState> emit) async {
    if (event.isAllocatedUser) {
      AllocatedAccountEntity? allocatedAccountEntity =
          allocatedAccountsRepository.fetchAccountForSelectedHPA(
              recordPtpMomEntity.allocatedAccountEntity?.loanAccountNumber);
      recordPtpMomEntity.allocatedAccountEntity = allocatedAccountEntity;
      _updateUIBasedOnFields(emit);
    } else {
      await callAccountDetailsApi(emit, isAllocatedUser: event.isAllocatedUser);
    }
  }

  Future<FutureOr<void>> callAccountDetailsApi(
      Emitter<SmeRecordPtpDataState> emit,
      {required bool isAllocatedUser}) async {
    emit(state.copyWith(showLoader: true));
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel: SmeAccountDetailsRequestModel(
                hpaNumber: recordPtpMomEntity
                        .allocatedAccountEntity?.loanAccountNumber ??
                    ""));
    if (result is Success<AccountDetailsEntity>) {
      recordPtpMomEntity.userId = result.data.allocatedUser;
      recordPtpMomEntity.allocatedAccountEntity =
          _mapToAllocatedAccountEntity(result.data);
      _updateUIBasedOnFields(emit);
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
    }
  }

  FutureOr<void> _onCheckAllDeniedRestriction(RecordPtpFieldSubmitEvent event,
      Emitter<SmeRecordPtpDataState> emit) async {
    initiateRequestState(emit);
    await systemStatusManager.requestAllRestrictions();
    final deniedRestrictions =
        systemStatusManager.permanentlyDeniedMandatoryRestrictions();
    if (deniedRestrictions.isNotEmpty) {
      emit(state.copyWith(
          restriction: deniedRestrictions,
          key: UniqueKey(),
          submitButtonEnable: true));
    } else {
      if (recordPtpMomEntity.allocatedAccountEntity?.clusterId != null &&
          (event.hpaNumber?.isNotEmpty ?? false)) {
        if ((recordPtpMomEntity.linkedLoanCount ?? 0) > 1) {
          if (_showLinkedBottomSheet) {
            emit(state.copyWith(
                ptpMomState: RecordPtpStateStatus.showBottomSheet,
                submitButtonEnable: true,
                stateCounter: uniqueStateCounter()));
          } else {
            await _submitButtonClicked(emit);
          }
        } else {
          await _submitButtonClicked(emit);
        }
      } else {
        await _submitButtonClicked(emit);
      }
    }
  }

  bool get _showLinkedBottomSheet {
    return ((recordPtpMomEntity.selectModeOfContact == kCall &&
            !(recordPtpMomEntity.selectedSupervisorVisitStatus ?? false) &&
            recordPtpMomEntity.superVisorVisitStatus ==
                SuperVisorVisitStatusTypes.enable) ||
        (recordPtpMomEntity.selectModeOfContact == kVisit &&
            !(recordPtpMomEntity.selectedSupervisorVisitStatus ?? false) &&
            recordPtpMomEntity.selectedVehicleSeenOption == kNo &&
            recordPtpMomEntity.superVisorVisitStatus ==
                SuperVisorVisitStatusTypes.enable));
  }

  int uniqueStateCounter() {
    counter = counter + 1;
    return counter;
  }

  Future<void> _getMasterData(Emitter<SmeRecordPtpDataState> emit) async {
    emit(state.copyWith(showLoader: true));
    Result<dynamic> result =
        await masterDataRepository.fetchSMEPtpMomMasterData();
    if (result is Success<PTPMOMMasterDataOfflineEntity>) {
      recordPtpMomEntity.modeOfContact = [kCall, kVisit];
      recordPtpMomEntity.selectModeOfContact = "";
      recordPtpMomEntity.haveYouSeenVehicleOptions = [kYes, kNo];
      recordPtpMomEntity.selectedVehicleSeenOption = "";
      recordPtpMomEntity.dispositionEntities =
          result.data.dispositionDataEntity;
      recordPtpMomEntity.subDispositionEntities = recordPtpMomEntity
          .dispositionEntities
          .map((e) => e.subDispositionDataEntity)
          .expand((list) => list)
          .toList();
      if (recordPtpMomEntity.isCollectPaymentStatus ?? false) {
        recordPtpMomEntity.selectModeOfContact = kVisit;
        recordPtpMomEntity.isModeOfContactEnable = false;
        DispositionDataOfflineModelEntity? selectedValue;
        try {
          selectedValue = recordPtpMomEntity.dispositionEntities
              .firstWhereOrNull((element) => element.name == kCollectPayment);
        } catch (_) {}
        recordPtpMomEntity.selectDispositionEntity = selectedValue;
      }
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
    }

    bool configurationDataResult =
        await configMasterDataRepository.fetchMasterConfigData();

    if (configurationDataResult) {
      recordPtpMomEntity.personContactedEntities =
          MasterConfig.dispositionDropdown.personContactedList;
      recordPtpMomEntity.vehicleWithEntities =
          MasterConfig.dispositionDropdown.collateralWithList;
      recordPtpMomEntity.proofOfVisitEntities =
          MasterConfig.dispositionDropdown.proofOfVisitList;
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
    }
  }

  Future<void> _getLocationDetails(Emitter<SmeRecordPtpDataState> emit) async {
    final position = await CommonUtils.getCurrentPosition();
    if (position != null) {
      recordPtpMomEntity.latitude = position.latitude;
      recordPtpMomEntity.longitude = position.longitude;
    } else {
      handleLocationPermissionFailure(
          kLocationPermissionPermanentlyDenied, emit);
    }
  }

  void handleLocationPermissionFailure(
      String message, Emitter<SmeRecordPtpDataState> emit) {
    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      submitButtonEnable: true,
      showMessage: message,
    ));
  }

  Future<void> _getNetworkStatus() async {
    await NetworkConnectivityInfo().isInternetAvailable().then((value) {
      recordPtpMomEntity.isOffline = !value;
    });
  }

  FutureOr<void> _getAllocatedAccounts(GetAllocatedAccountEvent event,
      Emitter<SmeRecordPtpDataState> emit) async {
    recordPtpMomEntity.userId = await storage.getItem(key: userID);
    recordPtpMomEntity.selectAddressEntity = null;
    recordPtpMomEntity.selectContactEntity = null;
    recordPtpMomEntity.isSendPaymentLinkStatus = event.isSendPaymentLinkStatus;
    recordPtpMomEntity.isCollectPaymentStatus = event.isCollectPaymentStatus;
    recordPtpMomEntity.isAllocatedUser = event.isAllocatedUser;
    recordPtpMomEntity.isUserHasLimitedAccess =
        UserSessionInfo().userInfoEntity.isUserHasLimitedAccess;
    if (event.isAllocatedUser) {
      AllocatedAccountEntity? allocatedAccountEntity =
          allocatedAccountsRepository
              .fetchAccountForSelectedHPA(event.hpaNumber);
      if (allocatedAccountEntity == null ||
          allocatedAccountEntity.loanAccountNumber.isEmpty == true ||
          allocatedAccountEntity.contactNumberList?.isEmpty == true ||
          allocatedAccountEntity.clusterId?.isEmpty == true) {
        emit(state.copyWith(showLoader: true));
        await getAccountDetailsApi(event.hpaNumber ?? "", emit);
      } else {
        recordPtpMomEntity.allocatedAccountEntity = allocatedAccountEntity;
        recordPtpMomEntity.isAccountBadDebt =
            allocatedAccountEntity.contractStatus == kBadDebt;
        recordPtpMomEntity.isAccountDisposalLoss =
            allocatedAccountEntity.contractStatus == kDL;
        _updateUIBasedOnFields(emit, isShowLoader: true);
      }
    } else {
      emit(state.copyWith(showLoader: true));
      await getAccountDetailsApi(event.hpaNumber ?? "", emit);
    }
    await Future.wait([
      _getMasterData(emit),
      _getLocationDetails(emit),
      _getNetworkStatus(),
    ]).then((value) {
      _updateUIBasedOnFields(emit);
    });
  }

  Future<void> getAccountDetailsApi(
      String hpaNumber, Emitter<SmeRecordPtpDataState> emit) async {
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel:
                SmeAccountDetailsRequestModel(hpaNumber: hpaNumber));
    if (result is Success<AccountDetailsEntity>) {
      handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
      handleAccountDetailsFailure(emit, result as Fail);
    }
  }

  void handleAccountDetailsFailure(
      Emitter<SmeRecordPtpDataState> emit, Fail failure) {
    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      showMessage: failure.errorMessage,
    ));
  }

  void handleAccountDetailsSuccess(Emitter<SmeRecordPtpDataState> emit,
      AccountDetailsEntity accountDetailsEntity) {
    recordPtpMomEntity.userId = accountDetailsEntity.allocatedUser;
    recordPtpMomEntity.isAccountBadDebt =
        accountDetailsEntity.loanDetailsEntity?.contractStatus == kBadDebt;
    recordPtpMomEntity.isAccountDisposalLoss =
        accountDetailsEntity.loanDetailsEntity?.contractStatus == kDL;

    recordPtpMomEntity.allocatedAccountEntity =
        _mapToAllocatedAccountEntity(accountDetailsEntity);
    _updateUIBasedOnFields(emit, isShowLoader: true);
  }

  AllocatedAccountEntity _mapToAllocatedAccountEntity(
      AccountDetailsEntity accountDetailsEntity) {
    return AllocatedAccountEntity(
      srVisitReqStat: accountDetailsEntity.srVisitReqStat,
      srVisitStatusDspDate: accountDetailsEntity.srVisitStatusDspDate,
      srVisitStatusExpDate: accountDetailsEntity.srVisitStatusExpDate,
      loanAccountNumber: accountDetailsEntity.hpaNumber ?? "",
      isRepaymentAboveTwoLakh: accountDetailsEntity.isRepaymentAboveTwoLakh,
      accountName: accountDetailsEntity.borrowerDetailsEntity?.isIndividual ??
              false
          ? "${accountDetailsEntity.customerDetailsEntity?.firstName.toString()} ${(accountDetailsEntity.customerDetailsEntity?.middleName.toString())} ${accountDetailsEntity.customerDetailsEntity?.lastName.toString()}"
          : accountDetailsEntity.borrowerDetailsEntity?.entityName ?? "",
      currentDemand: accountDetailsEntity.loanDetailsEntity?.currentDemand,
      customerEmail:
          accountDetailsEntity.borrowerDetailsEntity?.representativeEmailId,
      lineOfBusiness: accountDetailsEntity.loanDetailsEntity?.lineOfBusiness,
      contractStatus: accountDetailsEntity.loanDetailsEntity?.contractStatus,
      repoStatus: accountDetailsEntity.loanDetailsEntity?.repoStatus,
      preApprovedSettlementOffer:
          accountDetailsEntity.loanDetailsEntity?.preApprovedSettlementOffer,
      approvedSettlement:
          accountDetailsEntity.loanDetailsEntity?.approvedSettlement,
      totalOverdue: accountDetailsEntity.loanDetailsEntity?.totalOverdue,
      amount:
          accountDetailsEntity.loanDetailsEntity?.overdueDemand.toString() ??
              "",
      aic: accountDetailsEntity.loanDetailsEntity?.aic,
      legalCharges: accountDetailsEntity.loanDetailsEntity?.legalCharges,
      vehicleReleaseCharges:
          accountDetailsEntity.loanDetailsEntity?.vehicleReleaseCharges,
      chequeReturnCharges:
          accountDetailsEntity.loanDetailsEntity?.chequeReturnCharges,
      accountType: accountDetailsEntity.accountType,
      clusterId: accountDetailsEntity.borrowerDetailsEntity?.clusterId,
      isIndividual: accountDetailsEntity.borrowerDetailsEntity?.isIndividual,
      entityName: accountDetailsEntity.borrowerDetailsEntity?.entityName,
      loanAccountBranchCode: accountDetailsEntity.loanAccountBranchCode ?? "",
      contactNumberList:
          accountDetailsEntity.borrowerDetailsEntity?.contactNumbers
              ?.map(
                (e) => ContactNumberEntity(
                  id: e.id,
                  type: e.type,
                  isInvalidContactNumber: e.isInvalidContactNumber ?? true,
                  phoneNumber: e.phoneNumber,
                  isUnverified: e.isUnverified,
                ),
              )
              .toList(),
      addressEntity: accountDetailsEntity.borrowerDetailsEntity?.contactAddress
          ?.map(
            (e) => AddressEntity(
              primaryBorrowerAddressId: 0,
              primaryBorrowerAddressType: e.type,
              addressLine1: e.addressLine1,
              addressLine2: e.addressLine2,
              addressLine3: e.addressLine3,
              state: e.state,
              zipCode: e.zipCode,
              city: e.city,
              isAddressValid: e.isAddressValid,
            ),
          )
          .toList(),
    );
  }

  List<ContactNumberEntity> getContactNumber(
      {required List<ContactNumberEntity> contactNumberEntity}) {
    if (UserSessionInfo().userInfoEntity.isUserHasLimitedAccess) {
      if (contactNumberEntity.isNotEmpty) {
        for (var value in contactNumberEntity) {
          value.isMobileMasked =
              UserSessionInfo().userInfoEntity.isUserHasLimitedAccess;
        }
      }
    }
    return contactNumberEntity;
  }

  FutureOr<void> _getFieldChange(RecordPtpFieldChangeEvent event,
      Emitter<SmeRecordPtpDataState> emit) async {
    switch (event.selectField) {
      case RecordPtpFieldSelect.modeOfContact:
        recordPtpMomEntity.selectModeOfContact = event.selectModeOfContact;
        if (recordPtpMomEntity.isSendPaymentLinkStatus ?? false) {
          DispositionDataOfflineModelEntity? selectedValue;
          try {
            selectedValue = state.recordPtpEntity?.dispositionEntities
                .firstWhereOrNull(
                    (element) => element.name == kSendPaymentLink);
          } catch (_) {}
          recordPtpMomEntity.selectDispositionEntity = selectedValue;

          SubDispositionDataOfflineModelEntity? selectedSubDispositionValue;
          try {
            selectedSubDispositionValue = state
                .recordPtpEntity?.subDispositionEntities
                .firstWhereOrNull((element) => element.name == kQuickPay);
          } catch (_) {}
          recordPtpMomEntity.selectSubDispositionEntity =
              selectedSubDispositionValue;
        } else {
          recordPtpMomEntity.selectDispositionEntity = null;
          recordPtpMomEntity.selectPersonContactedEntity = null;
        }
        recordPtpMomEntity.ptpDateList = _getPTPDateList();
        break;
      case RecordPtpFieldSelect.personContacted:
        recordPtpMomEntity.selectPersonContactedEntity =
            event.selectPersonContactedEntity;
        if (recordPtpMomEntity.selectPersonContactedEntity?.name
                ?.toLowerCase() ==
            "${kNoContact.toLowerCase()}") {
          DispositionDataOfflineModelEntity? selectedValue;
          try {
            selectedValue = state.recordPtpEntity?.dispositionEntities
                .firstWhereOrNull(
                    (element) => element.name == kCustomerNonContactble);
          } catch (_) {}
          recordPtpMomEntity.selectDispositionEntity = selectedValue;
        }
        break;
      case RecordPtpFieldSelect.disposition:
        recordPtpMomEntity.selectDispositionEntity =
            event.selectDispositionEntity;
        if (recordPtpMomEntity.selectDispositionEntity?.name ==
            kSendPaymentLink) {
          SubDispositionDataOfflineModelEntity? selectedSubDispositionValue;
          try {
            selectedSubDispositionValue = state
                .recordPtpEntity?.subDispositionEntities
                .firstWhereOrNull((element) => element.name == kQuickPay);
          } catch (_) {}
          recordPtpMomEntity.selectSubDispositionEntity =
              selectedSubDispositionValue;
        } else if (recordPtpMomEntity.selectDispositionEntity?.name ==
                kPromiseToPay ||
            recordPtpMomEntity.selectDispositionEntity?.name ==
                kPromiseToPayBranch ||
            recordPtpMomEntity.selectDispositionEntity?.name == kFollowUp) {
          recordPtpMomEntity.selectSubDispositionEntity = recordPtpMomEntity
                      .selectDispositionEntity?.subDispositionDataEntity !=
                  null
              ? recordPtpMomEntity
                  .selectDispositionEntity?.subDispositionDataEntity.first
              : null;
        } else {
          recordPtpMomEntity.selectSubDispositionEntity = null;
        }
        break;
      case RecordPtpFieldSelect.subDisposition:
        recordPtpMomEntity.selectSubDispositionEntity =
            event.selectSubDispositionEntity;
        break;
      case RecordPtpFieldSelect.amount:
        recordPtpMomEntity.amount = event.amount;
        break;
      case RecordPtpFieldSelect.haveSeenInsuranceClaimForm:
        recordPtpMomEntity.selectedInsuranceClaimFormOption =
            event.selectHaveSeenInsuranceFormOption;
        break;
      case RecordPtpFieldSelect.insuranceClaimFormImages:
        recordPtpMomEntity.selectedInsuranceClaimFormImages =
            event.selectedInsuranceClaimFormImages ?? [];
        break;
      case RecordPtpFieldSelect.haveYouSeenFIR:
        recordPtpMomEntity.selectedHaveSeenFIROption =
            event.selectHaveYouSeenFIROption;
        break;
      case RecordPtpFieldSelect.firImages:
        recordPtpMomEntity.selectedFIRImages = event.selectedFIRImages ?? [];
        break;
      case RecordPtpFieldSelect.date:
        if (event.date != null &&
            recordPtpMomEntity.date != null &&
            date_time_helper.DateTimeHelper.isSameDay(
                event.date!, recordPtpMomEntity.date!)) {
          return;
        } else {
          recordPtpMomEntity.date = event.date;
          recordPtpMomEntity.time = null;
        }
        break;
      case RecordPtpFieldSelect.time:
        recordPtpMomEntity.time = event.time;
        break;
      case RecordPtpFieldSelect.address:
        recordPtpMomEntity.selectedAddressIndex = event.selectedAddressIndex;
        break;
      case RecordPtpFieldSelect.contact:
        recordPtpMomEntity.selectedPhoneIndex =
            event.selectedContactNumberIndex;
        break;
      case RecordPtpFieldSelect.haveYouSeen:
        recordPtpMomEntity.selectedVehicleSeenOption =
            event.selectHaveSeenOption;
        break;
      case RecordPtpFieldSelect.vehicleWith:
        recordPtpMomEntity.selectVehicleWithEntity = event.selectVehicleEntity;
        break;
      case RecordPtpFieldSelect.vehicleImages:
        recordPtpMomEntity.selectedVehicleImages =
            event.selectedVehicleImages ?? [];
        break;
      case RecordPtpFieldSelect.vehicleInsuranceImages:
        recordPtpMomEntity.selectedVehicleInsuranceImages =
            event.selectedVehicleInsuranceImages ?? [];
        break;
      case RecordPtpFieldSelect.deathCertificateImages:
        recordPtpMomEntity.selectedDeathCertificateImages =
            event.selectedDeathCertificateImages ?? [];
        break;
      case RecordPtpFieldSelect.consentLetterImages:
        recordPtpMomEntity.selectedConsentLetterImages =
            event.selectedConsentLetterImages ?? [];
        break;
      case RecordPtpFieldSelect.medicalReports:
        recordPtpMomEntity.selectedMedicalReportsImages =
            event.selectedMedicalReportImages ?? [];
        break;

      case RecordPtpFieldSelect.notaryAgreement:
        recordPtpMomEntity.selectedNotaryAgreementImages =
            event.selectedNotaryAgreementImages ?? [];
        break;

      case RecordPtpFieldSelect.govtLetter:
        recordPtpMomEntity.selectedGovtLetterImages =
            event.selectedGovtLetterImages ?? [];
        break;
      case RecordPtpFieldSelect.proofOfVisit:
        recordPtpMomEntity.selectProofOfVisitEntity =
            event.selectProofOfVisitEntity;
        break;
      case RecordPtpFieldSelect.comments:
        recordPtpMomEntity.comments = event.comments;
        break;
      case RecordPtpFieldSelect.mentionText:
        recordPtpMomEntity.mentionText = event.mentionText;
        break;
      case RecordPtpFieldSelect.proofIfImages:
        recordPtpMomEntity.selectedProofOfImages =
            event.selectedProofOfImages ?? [];
        break;
      case RecordPtpFieldSelect.supervisorVisit:
        recordPtpMomEntity.selectedSupervisorVisitStatus =
            event.isSupervisorVisit;
        break;
      case RecordPtpFieldSelect.calenderDate:
        DateFormat dateFormat = DateFormat("dd-MM-yyyy");
        if (event.calenderDate != null &&
            recordPtpMomEntity.calenderDate != null &&
            date_time_helper.DateTimeHelper.isSameDay(
                dateFormat.parse(event.calenderDate!.replaceAll("/", "-")),
                dateFormat.parse(recordPtpMomEntity.calenderDate!))) {
          return;
        } else {
          validateFormatCalendarDate(event.calenderDate ?? "");
          recordPtpMomEntity.time = null;
        }
        break;
      default:
        return;
    }
    _updateUIBasedOnFields(emit);
  }

  void validateFormatCalendarDate(String value) {
    recordPtpMomEntity.calenderDate =
        date_time_helper.DateTimeHelper.changeDateFormatRecordPtp(
            date_time_helper.DateTimeHelper.getDateFromString(
                value.replaceAll("/", "-"), kDashCharacter));
  }

  void initiateRequestState(emit) {
    state.recordPtpEntity?.isSubmitEnable = false;
    emit(state.copyWith(
        submitButtonEnable: false,
        showLoader: true,
        ptpMomState: RecordPtpStateStatus.loading));
  }

  FutureOr<void> _collectPaymentProceed(
      RecordPtpCollectPaymentProceedEvent event,
      Emitter<SmeRecordPtpDataState> emit) async {
    initiateRequestState(emit);
    if (await smeRecordPtpMomRepository.checkOnline() == false) {
      return emit(state.copyWith(
        showLoader: false,
        submitButtonEnable: true,
        stateCounter: uniqueStateCounter(),
        recordPtpMomAlert: SmeRecordPtpAlert(
          image: AppAsset.withdraw_prompt,
          title: noInternetConnection,
          description: noInternetConnection,
          isPopToPrevious: false,
        ),
      ));
    }

    await _navigateToCollectPayment(emit);
  }

  Future<void> _navigateToCollectPayment(
      Emitter<SmeRecordPtpDataState> emit) async {
    emit(state.copyWith(
      showLoader: false,
      collectPaymentScreenNavigation: true,
    ));
  }

  FutureOr<void> _submitButtonClicked(Emitter<SmeRecordPtpDataState> emit,
      {bool allowLinkedLoanDisposition = false}) async {
    if (recordPtpMomEntity.selectModeOfContact == kVisit &&
        (recordPtpMomEntity.longitude == null ||
            recordPtpMomEntity.latitude == null)) {
      await _getLocationDetails(emit);
    }
    UserInfoEntity userInfoEntity = UserSessionInfo().userInfoEntity;
    recordPtpMomEntity.isSupervisor = userInfoEntity.isSupervisor();
    recordPtpMomEntity.allowLinkedLoanDisposition = allowLinkedLoanDisposition;
    if (recordPtpMomEntity.selectModeOfContact == kVisit &&
        (recordPtpMomEntity.longitude == null ||
            recordPtpMomEntity.latitude == null)) {
      await _getLocationDetails(emit);
    }
    userLocationDbDataSourceImpl.storeUserLocationData(
        latitude: recordPtpMomEntity.latitude ?? 0,
        longitude: recordPtpMomEntity.longitude ?? 0,
        currentDate: DateTime.now());
    final Result<RecordPtpResponseModel> result =
        await smeRecordPtpMomRepository.recordPtpMom(
            recordPtpEntity: recordPtpMomEntity);
    if (result is Success<RecordPtpResponseModel>) {
      await updateSuperVisorVisitStatusToDB();
      handleRecordPtpSuccess(emit, result);
      if ((recordPtpMomEntity.selectDispositionEntity?.name ==
                  kCustomerNonContactble &&
              recordPtpMomEntity.selectSubDispositionEntity?.actionCode ==
                  kWrongContactActionCode) ||
          (recordPtpMomEntity.selectedPhoneIndex != -1)) {
        await updateInvalidContactStatusToDB();
      }

      if ((recordPtpMomEntity.selectDispositionEntity?.name ==
                  kCustomerNonContactble &&
              recordPtpMomEntity.selectSubDispositionEntity?.actionCode ==
                  kAddressNotFoundText) ||
          (recordPtpMomEntity.selectedAddressIndex != -1)) {
        await updateInvalidAddressStatusToDB();
      }
    } else if (result is Fail) {
      handleRecordPtpMomFailure(emit, result as Fail);
    }
  }

  void handleRecordPtpMomFailure(
      Emitter<SmeRecordPtpDataState> emit, Fail result) {
    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      showLoader: false,
      submitButtonEnable: true,
      recordPtpMomAlert: SmeRecordPtpAlert(
          image: AppAsset.document_failed,
          title: kPtpSubmitFailureMessage,
          description: ""),
    ));
  }

  Future<void> updateInvalidAddressStatusToDB() async {
    AddressEntity? addressEntityList =
        recordPtpMomEntity.selectedAddressIndex != -1
            ? (recordPtpMomEntity.allocatedAccountEntity
                ?.addressEntity?[recordPtpMomEntity.selectedAddressIndex!])
            : null;
    if (addressEntityList != null) {
      await allocatedAccountsRepository.updateAllocatedAccounts(
          hpaNumber:
              recordPtpMomEntity.allocatedAccountEntity?.loanAccountNumber ??
                  "",
          addressId: addressEntityList.primaryBorrowerAddressId,
          invalidAddressStatus:
              recordPtpMomEntity.selectSubDispositionEntity?.actionCode ==
                      kAddressNotFoundText
                  ? true
                  : false);
    }
  }

  Future<void> updateInvalidContactStatusToDB() async {
    ContactNumberEntity? contactNumberList =
        recordPtpMomEntity.selectedPhoneIndex != -1
            ? (recordPtpMomEntity.allocatedAccountEntity
                ?.contactNumberList?[recordPtpMomEntity.selectedPhoneIndex!])
            : null;
    if (contactNumberList != null) {
      await allocatedAccountsRepository.updateAllocatedAccounts(
          hpaNumber:
              recordPtpMomEntity.allocatedAccountEntity?.loanAccountNumber ??
                  "",
          contactNumberId: contactNumberList.id,
          invalidContactNumberStatus:
              recordPtpMomEntity.selectSubDispositionEntity?.actionCode ==
                      kWrongContactActionCode
                  ? true
                  : false);
    }
  }

  Future<void> updateSuperVisorVisitStatusToDB() async {
    if (recordPtpMomEntity.selectedSupervisorVisitStatus == true) {
      await allocatedAccountsRepository.updateAllocatedAccounts(
          hpaNumber:
              recordPtpMomEntity.allocatedAccountEntity?.loanAccountNumber ??
                  "",
          superVisorVisitStatus: kPendingRequest);
    } else {
      await allocatedAccountsRepository.updateAllocatedAccounts(
          hpaNumber:
              recordPtpMomEntity.allocatedAccountEntity?.loanAccountNumber ??
                  "",
          superVisorVisitStatus: recordPtpMomEntity.superVisorVisitStatus ==
                  SuperVisorVisitStatusTypes.enable
              ? kSuperVisorStatusEnable
              : recordPtpMomEntity.superVisorVisitStatus ==
                      SuperVisorVisitStatusTypes.disable
                  ? kPendingRequest
                  : kSuperVisorStatusHide);
    }
  }

  void handleRecordPtpSuccess(Emitter<SmeRecordPtpDataState> emit,
      Success<RecordPtpResponseModel> result) {
    Map<String, dynamic> map = _getDialogData(
        recordPtpMomEntity.selectDispositionEntity?.name,
        recordPtpMomEntity.calenderDate != null
            ? date_time_helper.DateTimeHelper.changeDateFormatRecordPtpPopup(
                date_time_helper.DateTimeHelper.getDateFromString(
                    recordPtpMomEntity.calenderDate, kDashCharacter))
            : date_time_helper.DateTimeHelper.changeDateFormatRecordPtpPopup(
                recordPtpMomEntity.date));

    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      submitButtonEnable: true,
      ptpMomState: RecordPtpStateStatus.submittedSuccessfully,
      showLoader: false,
      recordPtpMomAlert: SmeRecordPtpAlert(
          image: AppAsset.document_success,
          title: map[kTitle],
          description: map[kDesc]),
    ));
  }

  Map<String, dynamic> _getDialogData(
      String? dispositionName, String? selectedDateString) {
    Map<String, dynamic> dialogDetailsMap = {};
    switch (dispositionName) {
      case kPromiseToPay:
        dialogDetailsMap = {
          kTitle: kPtpSuccessMsgTitle,
          kDesc: "$kPTPScheduledFor\n$selectedDateString"
        };
        return dialogDetailsMap;
      case kPromiseToPayBranch:
        dialogDetailsMap = {
          kTitle: kPtpBranchSuccessMsgTitle,
          kDesc: "$kPTPScheduledFor\n$selectedDateString"
        };
        return dialogDetailsMap;
      case kFollowUp:
        dialogDetailsMap = {
          kTitle: kFollowUpSuccessMsgTitle,
          kDesc: "$kFollowUpScheduledFor\n$selectedDateString"
        };
        return dialogDetailsMap;
      case kCanNotPay:
        dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
        return dialogDetailsMap;
      case kWillNotPay:
        dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
        return dialogDetailsMap;
      case kCustomerNonContactble:
        dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
        return dialogDetailsMap;
      default:
        dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
        return dialogDetailsMap;
    }
  }

  void _updateUIBasedOnFields(Emitter<SmeRecordPtpDataState> emit,
      {bool isShowLoader = false}) {
    bool isValid = validateFields();
    recordPtpMomEntity.isSubmitEnable = isValid;
    SmeRecordPtpDataState newState =
        getCurrentFieldState(isShowLoader: isShowLoader);
    emit(newState);
  }

  bool _isAddAddress() {
    final addressList =
        recordPtpMomEntity.allocatedAccountEntity?.addressEntity;
    if (addressList?.isNotEmpty == true &&
        addressList!.length < kAddressCount) {
      return true;
    }
    return false;
  }

  bool _isAddContactNumber() {
    final contactNumberList =
        recordPtpMomEntity.allocatedAccountEntity?.contactNumberList;
    if (contactNumberList?.isNotEmpty == true &&
        contactNumberList!.length < kContactsCount) {
      return true;
    }
    return false;
  }

  bool validateAmount() {
    if (recordPtpMomEntity.amount == null || recordPtpMomEntity.amount == 0) {
      fieldError?.amount = kAmountCanNotEmpty;
      return false;
    }
    return true;
  }

  bool validatePTPDate() {
    return recordPtpMomEntity.date == null ? false : true;
  }

  bool validateCalenderDate() {
    return recordPtpMomEntity.calenderDate == null ? false : true;
  }

  bool validateAddress() {
    return recordPtpMomEntity.selectedAddressIndex == -1 ? false : true;
  }

  bool validateContact() {
    return recordPtpMomEntity.selectedPhoneIndex == -1 ? false : true;
  }

  bool validateSubDisposition() {
    return recordPtpMomEntity.selectSubDispositionEntity == null ? false : true;
  }

  bool validateProofOfVisit() {
    return recordPtpMomEntity.selectProofOfVisitEntity == null ? false : true;
  }

  bool validateConsentLetter() {
    return recordPtpMomEntity.selectedConsentLetterImages.isEmpty
        ? false
        : true;
  }

  bool validateMentionText() {
    if (recordPtpMomEntity.selectProofOfVisitEntity?.name == kOther &&
        recordPtpMomEntity.mentionText != null &&
        recordPtpMomEntity.mentionText?.isNotEmpty == true) {
      return true;
    } else if (recordPtpMomEntity.selectProofOfVisitEntity?.name != kOther) {
      return true;
    }
    return false;
  }

  bool validateHaveYouSeenTheVehicle() {
    return recordPtpMomEntity.selectedVehicleSeenOption == null ? false : true;
  }

  bool validateHaveInsuranceClaimForm() {
    return recordPtpMomEntity.selectedInsuranceClaimFormOption == null
        ? false
        : true;
  }

  bool validateHaveYouSeenFIR() {
    return recordPtpMomEntity.selectedHaveSeenFIROption == null ? false : true;
  }

  bool validateVehicleWith() {
    if (recordPtpMomEntity.selectedVehicleSeenOption?.isEmpty ?? true) {
      return false;
    } else if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
        (recordPtpMomEntity.selectedVehicleImages.isEmpty)) {
      return false;
    }
    return true;
  }

  bool validateCollectPaymentWithCash() {
    return (recordPtpMomEntity.selectSubDispositionEntity?.name == kCash &&
            recordPtpMomEntity.consumedLimitType !=
                ConsumedLimitType.withInLimit)
        ? false
        : true;
  }

  bool validateInsurancePending() {
    bool isSubDispositionValid = validateSubDisposition();
    // Commenting isHaveYouSeenInsuranceClaimFormValid might need later
    // bool isHaveYouSeenInsuranceClaimFormValid =
    //     validateHaveInsuranceClaimForm();
    bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
    if (isHaveYouSeenTheVehicleValid) {
      bool isVehicleValid = validateVehicleWith();
      return isSubDispositionValid &&
          //    isHaveYouSeenInsuranceClaimFormValid &&
          isVehicleValid;
    }
    return isSubDispositionValid &&
        //  isHaveYouSeenInsuranceClaimFormValid &&
        isHaveYouSeenTheVehicleValid;
  }

  bool validateVehicleTheftStolen() {
    bool isSubDispositionValid = validateSubDisposition();
    bool isHaveYouSeenFIRValid = validateHaveYouSeenFIR();
    return isSubDispositionValid && isHaveYouSeenFIRValid;
  }

  bool validationsForDoorLocked() {
    bool isSubDispositionValid = validateSubDisposition();
    bool isAddressValid = validateAddress();
    bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
    bool isProofOfVisitValid = validateProofOfVisit();
    bool isValidMentionText = validateMentionText();
    bool isValidImageProof = validateProofOfImage();
    if (isHaveYouSeenTheVehicleValid) {
      bool isVehicleValid = validateVehicleWith();
      return isSubDispositionValid &&
          isAddressValid &&
          isProofOfVisitValid &&
          isValidMentionText &&
          isValidImageProof &&
          isVehicleValid;
    }
    return isSubDispositionValid &&
        isAddressValid &&
        isProofOfVisitValid &&
        isValidMentionText &&
        isValidImageProof &&
        isHaveYouSeenTheVehicleValid;
  }

  bool validateProofOfImage() {
    return recordPtpMomEntity.selectedProofOfImages.isEmpty ? false : true;
  }

  bool validatePromisePayVisit() {
    bool isAmountValid = validateAmount();
    bool isDateValid = validateCalenderDate();
    bool isAddressValid = validateAddress();
    if ((state.recordPtpEntity?.selectModeOfContact == kVisit &&
            state.recordPtpEntity?.selectDispositionEntity?.name ==
                kPromiseToPay &&
            state.recordPtpEntity?.allocatedAccountEntity?.contractStatus ==
                kDL) ||
        (state.recordPtpEntity?.selectModeOfContact == kVisit &&
            state.recordPtpEntity?.selectDispositionEntity?.name ==
                kPromiseToPay &&
            (state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kRepossessionAndPoliceIntimation ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kRepossessionPostIntimationToCustomer ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kRepossessionVehicleDisposed ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kSurrenderRepossessionAndPoliceIntimation ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kSurrenderPostIntimationToCustomer ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kSurrenderVehicleDisposed))) {
      return isAmountValid && isDateValid && isAddressValid;
    } else {
      bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
      if (isHaveYouSeenTheVehicleValid) {
        bool isVehicleValid = validateVehicleWith();
        return isAmountValid && isDateValid && isAddressValid && isVehicleValid;
      }
      return isAmountValid &&
          isDateValid &&
          isAddressValid &&
          isHaveYouSeenTheVehicleValid;
    }
  }

  bool validateFields() {
    // Validation for showing error below.
    fieldError = PtpMomFieldError();

    RecordPtpWhichForm? whichCase = recordPtpMomEntity.whichFormCase();
    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayCall:
        bool isAmountValid = validateAmount();
        bool isDateValid = validateCalenderDate();
        bool isAddressValid = validateAddress();
        return isAmountValid && isDateValid && isAddressValid;
      case RecordPtpWhichForm.promiseToPayWalkInBranchCall:
        bool isAmountValid = validateAmount();
        bool isCalenderDateValid = validateCalenderDate();
        return isAmountValid && isCalenderDateValid;
      case RecordPtpWhichForm.followupCall:
        bool isContactValid = validateContact();
        bool isCalenderDateValid = validateCalenderDate();
        return isCalenderDateValid && isContactValid;
      case RecordPtpWhichForm.promiseToPayVisit:
        return validatePromisePayVisit();
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
        bool isAmountValid = validateAmount();
        bool isDateValid = validateCalenderDate();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        if (isHaveYouSeenTheVehicleValid) {
          bool isVehicleValid = validateVehicleWith();
          return isAmountValid && isDateValid && isVehicleValid;
        }
        return isAmountValid && isDateValid && isHaveYouSeenTheVehicleValid;
      case RecordPtpWhichForm.followupVisit:
        bool isAddressValid = validateAddress();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        bool isValidateDate = validateCalenderDate();

        if (isHaveYouSeenTheVehicleValid) {
          bool isVehicleValid = validateVehicleWith();
          return isValidateDate && isAddressValid && isVehicleValid;
        }
        return isValidateDate && isAddressValid && isHaveYouSeenTheVehicleValid;
      case RecordPtpWhichForm.customerNonContactableCall:
        bool isSubDispositionValid = validateSubDisposition();
        bool isContactValid = validateContact();
        return isSubDispositionValid && isContactValid;
      case RecordPtpWhichForm.customerNonContactableVisit:
        bool isSubDispositionValid = validateSubDisposition();
        bool isAddressValid = validateAddress();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerShifted ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kAddressNotFoundText ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerAndVehicleNotTraceable) {
          return isSubDispositionValid && isAddressValid;
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kDoorLocked) {
          return validationsForDoorLocked();
        }
        if (isHaveYouSeenTheVehicleValid) {
          bool isVehicleValid = validateVehicleWith();
          return isSubDispositionValid && isAddressValid && isVehicleValid;
        }
        return isSubDispositionValid && isAddressValid;
      case RecordPtpWhichForm.canNotPayCall:
        bool isSubDispositionValid = validateSubDisposition();
        return isSubDispositionValid;
      case RecordPtpWhichForm.willNotPayCall:
        bool isSubDispositionValid = validateSubDisposition();
        return isSubDispositionValid;
      case RecordPtpWhichForm.canNotPayVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          return validateInsurancePending();
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name
                .toLowerCase() ==
            "${kCanNotPayVehicleTheftStolen.toLowerCase()}") {
          return validateVehicleTheftStolen();
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kVehicleSeizedByGovt ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kVehicleSeizedAgency) {
          bool isSubDispositionValid = validateSubDisposition();
          return isSubDispositionValid;
        } else {
          bool isSubDispositionValid = validateSubDisposition();
          bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
          if (isHaveYouSeenTheVehicleValid) {
            bool isVehicleValid = validateVehicleWith();
            return isSubDispositionValid && isVehicleValid;
          }
          return isSubDispositionValid && isHaveYouSeenTheVehicleValid;
        }
      case RecordPtpWhichForm.willNotPayVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          return validateInsurancePending();
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name
                .toLowerCase() ==
            "${kWillNotPayVehicleTheftStolen.toLowerCase()}") {
          return validateVehicleTheftStolen();
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kVehicleSeizedByGovt ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kVehicleSeizedAgency) {
          bool isSubDispositionValid = validateSubDisposition();
          return isSubDispositionValid;
        } else {
          bool isSubDispositionValid = validateSubDisposition();
          bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
          if (isHaveYouSeenTheVehicleValid) {
            bool isVehicleValid = validateVehicleWith();
            return isSubDispositionValid && isVehicleValid;
          }
          return isSubDispositionValid && isHaveYouSeenTheVehicleValid;
        }
      case RecordPtpWhichForm.paymentDoneByCustomerCall:
        return validateSubDisposition();
      case RecordPtpWhichForm.paymentDoneByCustomerVisit:
        bool isSubDispositionValid = validateSubDisposition();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        if (isHaveYouSeenTheVehicleValid) {
          bool isVehicleValid = validateVehicleWith();
          return isSubDispositionValid && isVehicleValid;
        }
        return isSubDispositionValid && isHaveYouSeenTheVehicleValid;
      case RecordPtpWhichForm.sendPaymentLinkCall:
        return validateSubDisposition();
      case RecordPtpWhichForm.sendPaymentLinkVisit:
        bool isSubDispositionValid = validateSubDisposition();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        if (isHaveYouSeenTheVehicleValid) {
          bool isVehicleValid = validateVehicleWith();
          return isSubDispositionValid && isVehicleValid;
        }
        return isSubDispositionValid && isHaveYouSeenTheVehicleValid;
      case RecordPtpWhichForm.collectPaymentVisit:
        bool isSubDispositionValid = validateSubDisposition();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        bool isCollectPaymentCashValid = validateCollectPaymentWithCash();
        if (isHaveYouSeenTheVehicleValid) {
          bool isVehicleValid = validateVehicleWith();
          return isSubDispositionValid &&
              isVehicleValid &&
              isCollectPaymentCashValid;
        }
        return isSubDispositionValid &&
            isHaveYouSeenTheVehicleValid &&
            isCollectPaymentCashValid;
      case RecordPtpWhichForm.customerReadySettleCall:
        return validateConsentLetter();
      case RecordPtpWhichForm.customerReadySettleVisit:
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        return isHaveYouSeenTheVehicleValid
            ? (validateVehicleWith() && validateConsentLetter())
            : (isHaveYouSeenTheVehicleValid && validateConsentLetter());
      default:
        break;
    }
    return false;
  }

  List<ContactNumberEntity>? _getContacts() {
    return recordPtpMomEntity.allocatedAccountEntity?.contactNumberList
            ?.toList() ??
        [];
  }

  void _getContactNumberText(List<ContactNumberEntity>? contactNumberList) {
    recordPtpMomEntity.contactNumberText =
        recordPtpMomEntity.selectedPhoneIndex != -1
            ? (contactNumberList?[recordPtpMomEntity.selectedPhoneIndex!]
                .phoneNumber)
            : "";
  }

  void _getAddressText() {
    if (recordPtpMomEntity.selectedAddressIndex != -1) {
      AddressEntity? addressEntity = recordPtpMomEntity.allocatedAccountEntity
          ?.addressEntity?[recordPtpMomEntity.selectedAddressIndex ?? -1];
      recordPtpMomEntity.contactAddressText =
          addressEntity?.addessTypeName() ?? "";
      recordPtpMomEntity.contactFullAddress = addressEntity?.address() ?? "";
    }
  }

  List<DateTime> _getPTPDateList() {
    List<DateTime> datetimeValuesList =
        date_time_helper.DateTimeHelper.getNextCalenderDays(
            numberOfDays: MasterConfig.dataConfig.kNextPTPFollowDaysValue,
            dateTime: DateTime.now());
    return datetimeValuesList;
  }

  SmeRecordPtpDataState getCurrentFieldState({bool isShowLoader = false}) {
    _getAddressText();
    final contactNumberList = _getContacts();
    _getContactNumberText(contactNumberList);
    return SmeRecordPtpDataState(
        stateCounter: uniqueStateCounter(),
        recordPtpEntity: recordPtpMomEntity,
        ptpMomState: RecordPtpStateStatus.updateField,
        fieldError: fieldError,
        showLoader: isShowLoader,
        isAddNumber: _isAddContactNumber(),
        isAddAddress: _isAddAddress(),
        userInfoEntity: userInfoEntity,
        isOffline: recordPtpMomEntity.isOffline);
  }

  FutureOr<void> _restrictNonDigitalPayment(emit) async {
    if (unDepositedPaymentsListEntity.isNotEmpty) {
      String errMsg = await _getRestrictionMsg(unDepositedPaymentsListEntity);
      if (errMsg.isNotEmpty) {
        emit(state.copyWith(
            unDepositedPaymentsErrMsg: errMsg,
            showLoader: false,
            isUnDepositedPayments: true));
        recordPtpMomEntity.selectSubDispositionEntity = null;
      }
    }
  }

  Future<String> _getRestrictionMsg(
      List<UnDepositedPaymentsEntity> unDepositedPaymentsListEntity) async {
    List<UnDepositedPaymentsEntity> cashUnDepositedPayments = [];
    List<UnDepositedPaymentsEntity> chequeDdUnDepositedPayments = [];
    DateTime? cashOldestReceiptDate;
    DateTime? chequeDdOldestReceiptDate;
    bool showCashErrMsg = false;
    bool showChequeDdErrMsg = false;
    String errorMessage = "";
    int cashDueDayMaxLimit =
        ((await remoteConfigRepository.getRemoteConfigData())
                .cashDueDayMaxLimit ??
            2);
    int chequeDdDueDayMaxLimit =
        ((await remoteConfigRepository.getRemoteConfigData())
                .cashDueDayMaxLimit ??
            4);

    cashUnDepositedPayments = unDepositedPaymentsListEntity
        .where((element) =>
            element.paymentMode?.toLowerCase() == kCash.toLowerCase())
        .toList();
    chequeDdUnDepositedPayments = unDepositedPaymentsListEntity
        .where((element) =>
            element.paymentMode?.toLowerCase() == kDD.toLowerCase() ||
            element.paymentMode?.toLowerCase() == kCheque.toLowerCase())
        .toList();
    if (cashUnDepositedPayments.isNotEmpty) {
      cashOldestReceiptDate = DateTime.parse(cashUnDepositedPayments
          .map((e) => e.receiptDate ?? DateTime.now().toString())
          .reduce(
              (current, next) => current.compareTo(next) < 0 ? current : next));
    }
    if (chequeDdUnDepositedPayments.isNotEmpty) {
      chequeDdOldestReceiptDate = DateTime.parse(chequeDdUnDepositedPayments
          .map((e) => e.receiptDate ?? DateTime.now().toString())
          .reduce(
              (current, next) => current.compareTo(next) < 0 ? current : next));
    }
    if (cashOldestReceiptDate != null &&
        cashOldestReceiptDate.difference(DateTime.now()).inDays.abs() >
            cashDueDayMaxLimit) {
      showCashErrMsg = true;
    }
    if (chequeDdOldestReceiptDate != null &&
        chequeDdOldestReceiptDate.difference(DateTime.now()).inDays.abs() >
            chequeDdDueDayMaxLimit) {
      showChequeDdErrMsg = true;
    }

    if (showCashErrMsg && showChequeDdErrMsg) {
      errorMessage = kDueDayErrorMessage;
    } else if (showCashErrMsg) {
      errorMessage = kCashDueDayErrorMessage(cashDueDayMaxLimit);
    } else if (showChequeDdErrMsg) {
      errorMessage = kChequeDdDueDayErrorMessage(chequeDdDueDayMaxLimit);
    }
    return errorMessage;
  }
}

class PtpMomFieldError {
  String? amount;

  PtpMomFieldError({this.amount});

  String? getError() {
    return amount;
  }

  PtpMomFieldError copyWith() {
    return PtpMomFieldError(amount: amount);
  }
}
