import "dart:async";
import "package:bloc/bloc.dart";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "package:dls/assets/app_asset.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:network/assets/constants.dart";
import "package:storage/storage_manager.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/number_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart" as date_time_helper;
import "../../../../../network/network_service.dart";
import "../../../../accounts/account_details/data/datasource/remote/account_details_api.dart";
import "../../../../accounts/account_details/data/model/account_details_request_model.dart";
import "../../../../accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../../accounts/account_details/domain/repositories/account_details_repository.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../common/ptp_disposition_constants.dart";
import "../../../../data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../../data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "../../data/datasource/remote/undeposited_payments_api.dart";
import "../../data/repository_impl/undeposited_payments_repository_impl.dart";
import "../../domain/entities/customer_traceable_entity.dart";
import "../../domain/entities/media_upload_entity.dart";
import "../../domain/entities/media_upload_request_entity.dart";
import "../../domain/entities/record_ptp_enums.dart";
import "package:image_picker/image_picker.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../data/datasource/remote/record_ptp_api.dart";
import "../../data/model/record_ptp_response_model.dart";
import "../../data/repository_impl/record_ptp_repository_impl.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/supervisor_visit_entity.dart";
import "../../domain/entities/undeposited_payments_entity.dart";
import "../../domain/repositories/record_ptp_repository.dart";
import "../../domain/repositories/undeposited_payments_repository.dart";
part "record_ptp_event.dart";
part "record_ptp_state.dart";

class RecordPtpAlert extends Equatable {
  final AppAsset? image;
  final String title;
  final String description;
  final bool isPopToPrevious;

  const RecordPtpAlert({
    required this.image,
    required this.title,
    required this.description,
    this.isPopToPrevious = true,
  });

  RecordPtpAlert copyWith() {
    return RecordPtpAlert(
      image: image,
      title: title,
      description: description,
      isPopToPrevious: isPopToPrevious,
    );
  }

  @override
  List<Object?> get props => [image, title, description, isPopToPrevious];
}

class RecordPtpBloc extends Bloc<RecordPtpEvent, RecordPtpDataState> {
  late RecordPtpRepository recordPtpMomRepository;
  late PTPMOMMasterDataRepository masterDataRepository;
  late AllocatedAccountsRepository allocatedAccountsRepository;
  late AccountDetailsRepository accountDetailsRepository;
  late UnDepositedPaymentsRepository unDepositedPaymentsRepository;
  RecordPtpEntity recordPtpMomEntity = RecordPtpEntity();
  List<UnDepositedPaymentsEntity> unDepositedPaymentsListEntity = [];
  PtpMomFieldError? fieldError;
  int counter = 0;
  late SystemStatusManager systemStatusManager;
  RecordPtpBloc({
    RecordPtpRepository? recordPtpMomRepository,
    PTPMOMMasterDataRepository? masterDataRepositoryObj,
    AllocatedAccountsRepository? allocatedAccountsRepository,
    AccountDetailsRepository? accountDetailsRepository,
    UnDepositedPaymentsRepository? unDepositedPaymentsRepository,
    SystemStatusManager? systemStatusManager,
  }) : super(RecordPtpDataState()) {
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    masterDataRepository = masterDataRepositoryObj ??
        PTPMOMMasterDataRepositoryImpl(
            dataSource: PTPMOMMasterDataDBSourceImpl(
                buildNumber: databaseSchemaVersion));
    this.recordPtpMomRepository = recordPtpMomRepository ??
        RecordPtpMomRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            recordPtpMomApi: RecordPtpApi(CollectionNetworkClient().dio));
    this.accountDetailsRepository = accountDetailsRepository ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    this.unDepositedPaymentsRepository = unDepositedPaymentsRepository ??
        UnDepositedPaymentsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            unDepositedPaymentsApi:
                UnDepositedPaymentsApi(CollectionNetworkClient().dio));

    this.systemStatusManager = systemStatusManager ??
        SystemStatusManagerImpl(
            completeRequestList: [
              RestrictionType.network,
              RestrictionType.airplane,
              RestrictionType.gps,
              RestrictionType.autoTimeZone
            ],
            mandatoryRequestList: [
              RestrictionType.network,
              RestrictionType.airplane,
              RestrictionType.gps,
              RestrictionType.autoTimeZone
            ],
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
    on<RecordPtpMasterDataEvent>(_getMasterData);
    on<RecordPtpFieldChangeEvent>(_getFieldChange);
    on<RecordPtpFieldSubmitEvent>(_onCheckAllDeniedRestriction);
    on<RecordPtpGetLocationDetailsEvent>(_getLocationDetails);
    on<GetAllocatedAccountEvent>(_getAllocatedAccounts);
    on<RecordPtpCollectPaymentProceedEvent>(_collectPaymentProceed);
    on<GetNetworkStatusEvent>(_getNetworkStatus);
  }
  FutureOr<void> _onCheckAllDeniedRestriction(
      RecordPtpFieldSubmitEvent event, Emitter<RecordPtpDataState> emit) async {
    await systemStatusManager.requestAllRestrictions();
    final deniedRestrictions =
        systemStatusManager.permanentlyDeniedMandatoryRestrictions();
    if (deniedRestrictions.isNotEmpty) {
      emit(state.copyWith(
          restriction: deniedRestrictions,
          key: UniqueKey()));
    } else {
     await _submitButtonClicked(event, emit);
    }
  }

  int uniqueStateCounter() {
    counter = counter + 1;
    return counter;
  }

  FutureOr<void> _getMasterData(
      RecordPtpMasterDataEvent event, Emitter<RecordPtpDataState> emit) async {
    emit(state.copyWith(showLoader: true));
    Result<dynamic> result = await masterDataRepository.fetchPtpMomMasterData();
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
              .firstWhere((element) => element.name == kCollectPayment);
        } catch (_) {}
        recordPtpMomEntity.selectDispositionEntity = selectedValue;
      }
      _updateUIBasedOnFields(emit,
          isShowLoader: !(recordPtpMomEntity.isAllocatedUser ?? false));
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
    }

    Result<dynamic> configurationDataResult =
        await masterDataRepository.fetchPtpMomConfigurationsData();
    if (configurationDataResult is Success<PTPMOMConfigCollectionsDataEntity>) {
      recordPtpMomEntity.personContactedEntities =
          configurationDataResult.data.personContactedDataEntity ?? [];
      recordPtpMomEntity.vehicleWithEntities =
          configurationDataResult.data.vehicleWithDataEntity ?? [];
      recordPtpMomEntity.proofOfVisitEntities =
          configurationDataResult.data.proofOfVisitDataEntity ?? [];
      _updateUIBasedOnFields(emit,
          isShowLoader: !(recordPtpMomEntity.isAllocatedUser ?? false));
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
    }
  }

  FutureOr<void> _getLocationDetails(RecordPtpGetLocationDetailsEvent event,
      Emitter<RecordPtpDataState> emit) async {
    CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        recordPtpMomEntity.latitude = position.latitude;
        recordPtpMomEntity.longitude = position.longitude;
      } else {
        handleLocationPermissionFailure(
            kLocationPermissionPermanentlyDenied, emit);
      }
    });
  }

  void handleLocationPermissionFailure(
      String message, Emitter<RecordPtpDataState> emit) {
    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      showMessage: message,
    ));
  }

  FutureOr<void> _getNetworkStatus(
      GetNetworkStatusEvent event, Emitter<RecordPtpDataState> emit) async {
    await NetworkConnectivityInfo().isConnected().then((value) {
      recordPtpMomEntity.isOffline = !value;
      _updateUIBasedOnFields(emit,
          isShowLoader: !(recordPtpMomEntity.isAllocatedUser ?? false));
    });
  }

  FutureOr<void> _getAllocatedAccounts(
      GetAllocatedAccountEvent event, Emitter<RecordPtpDataState> emit) async {
    recordPtpMomEntity.userId = await Storage.localManager.getItem(key: userID);
    recordPtpMomEntity.selectAddressEntity = null;
    recordPtpMomEntity.selectContactEntity = null;
    recordPtpMomEntity.isSendPaymentLinkStatus = event.isSendPaymentLinkStatus;
    recordPtpMomEntity.isCollectPaymentStatus = event.isCollectPaymentStatus;
    recordPtpMomEntity.isAllocatedUser = event.isAllocatedUser;
    if (event.isAllocatedUser) {
      AllocatedAccountEntity? allocatedAccountEntity =
          allocatedAccountsRepository
              .fetchAccountForSelectedHPA(event.hpaNumber);
      recordPtpMomEntity.allocatedAccountEntity = allocatedAccountEntity;
      _updateUIBasedOnFields(emit);
    } else {
      await getAccountDetailsApi(event.hpaNumber ?? "", emit);
    }
    await getSuperVisorVisitDetails(event.hpaNumber ?? "", emit);
    await getCustomerTraceableDetails(event.hpaNumber ?? "", emit);
    await getUnDepositedPayments(emit);
  }

  Future<void> getSuperVisorVisitDetails(
      String hpaNumber, Emitter<RecordPtpDataState> emit) async {
    final Result<SuperVisorVisitEntity> result = await recordPtpMomRepository
        .getSuperVisorVisitDetails(hpaNumber: hpaNumber);
    if (result is Success<SuperVisorVisitEntity>) {
      recordPtpMomEntity.superVisorVisitStatus = result.data.status;
      _updateUIBasedOnFields(emit);
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
    }
  }

  Future<void> getCustomerTraceableDetails(
      String hpaNumber, Emitter<RecordPtpDataState> emit) async {
    final Result<CustomerTraceableEntity> result =
        await recordPtpMomRepository.getCustomerTraceableDetails(
            hpaNumber: hpaNumber,
            dispositionType: kCustomerNonContactble,
            contactMode: kVisit);
    if (result is Success<CustomerTraceableEntity>) {
      recordPtpMomEntity.customerTraceableStatusTypes = result.data.status;
      _updateUIBasedOnFields(emit);
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
    }
  }

  FutureOr<void> getUnDepositedPayments(
      Emitter<RecordPtpDataState> emit) async {
    if (await recordPtpMomRepository.checkOnline() == true) {
      //Calling UnDepositedPayments Api
      final Result<List<UnDepositedPaymentsEntity>> result =
          await unDepositedPaymentsRepository.fetchUnDepositedPayments();
      if (result is Success<List<UnDepositedPaymentsEntity>>) {
        unDepositedPaymentsListEntity = result.data;
      } else if (result is Fail) {
        emit(state.copyWith(showLoader: false));
      }
    }
  }

  Future<void> getAccountDetailsApi(
      String hpaNumber, Emitter<RecordPtpDataState> emit) async {
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel:
                AccountDetailsRequestModel(hpaNumber: hpaNumber));
    if (result is Success<AccountDetailsEntity>) {
      handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      emit(state.copyWith(showLoader: false));
      handleAccountDetailsFailure(emit, result as Fail);
    }
  }

  void handleAccountDetailsFailure(
      Emitter<RecordPtpDataState> emit, Fail failure) {
    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      showMessage: failure.errorMessage,
    ));
  }

  void handleAccountDetailsSuccess(Emitter<RecordPtpDataState> emit,
      AccountDetailsEntity accountDetailsEntity) {
    recordPtpMomEntity.allocatedAccountEntity =
        _mapToAllocatedAccountEntity(accountDetailsEntity);
    _updateUIBasedOnFields(emit);
  }

  AllocatedAccountEntity _mapToAllocatedAccountEntity(
      AccountDetailsEntity accountDetailsEntity) {
    return AllocatedAccountEntity(
      loanAccountNumber: accountDetailsEntity.hpaNumber ?? "",
      accountName:
          "${accountDetailsEntity.customerDetailsEntity?.firstName.toString()} ${(accountDetailsEntity.customerDetailsEntity?.middleName.toString())} ${accountDetailsEntity.customerDetailsEntity?.lastName.toString()}",
      currentDemand: accountDetailsEntity.loanDetailsEntity?.currentDemand,
      lineOfBusiness: accountDetailsEntity.loanDetailsEntity?.lineOfBusiness,
      contractStatus: accountDetailsEntity.loanDetailsEntity?.contractStatus,
      repoStatus: accountDetailsEntity.loanDetailsEntity?.repoStatus,
      totalOverdue: accountDetailsEntity.loanDetailsEntity?.totalOverdue,
      aic: accountDetailsEntity.loanDetailsEntity?.aic,
      legalCharges: accountDetailsEntity.loanDetailsEntity?.legalCharges,
      cashHandlingCharges:
          accountDetailsEntity.loanDetailsEntity?.cashHandlingCharges,
      vehicleReleaseCharges:
          accountDetailsEntity.loanDetailsEntity?.vehicleReleaseCharges,
      chequeReturnCharges:
          accountDetailsEntity.loanDetailsEntity?.chequeReturnCharges,
      accountType: accountDetailsEntity.accountType,
      clusterId: accountDetailsEntity.customerDetailsEntity?.clusterId,
      isIndividual: accountDetailsEntity.borrowerDetailsEntity?.isIndividual,
      entityName: accountDetailsEntity.borrowerDetailsEntity?.entityName,
      contactNumberList:
          accountDetailsEntity.borrowerDetailsEntity?.contactNumbers
              ?.map(
                (e) => ContactNumberEntity(
                  id: e.id,
                  type: e.type,
                  isContactNumberValid: e.isContactNumberValid ?? true,
                  phoneNumber: e.phoneNumber,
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
                addressLine3: "",
                state: e.state,
                city: e.city),
          )
          .toList(),
    );
  }

  FutureOr<void> _getFieldChange(
      RecordPtpFieldChangeEvent event, Emitter<RecordPtpDataState> emit) async {
    switch (event.selectField) {
      case RecordPtpFieldSelect.modeOfContact:
        recordPtpMomEntity.selectModeOfContact = event.selectModeOfContact;
        if (recordPtpMomEntity.isSendPaymentLinkStatus ?? false) {
          DispositionDataOfflineModelEntity? selectedValue;
          try {
            selectedValue = state.recordPtpEntity?.dispositionEntities
                .firstWhere((element) => element.name == kSendPaymentLink);
          } catch (_) {}
          recordPtpMomEntity.selectDispositionEntity = selectedValue;

          SubDispositionDataOfflineModelEntity? selectedSubDispositionValue;
          try {
            selectedSubDispositionValue = state
                .recordPtpEntity?.subDispositionEntities
                .firstWhere((element) => element.name == kQuickPay);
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
        if (recordPtpMomEntity.selectPersonContactedEntity?.name ==
            kNoContact) {
          DispositionDataOfflineModelEntity? selectedValue;
          try {
            selectedValue = state.recordPtpEntity?.dispositionEntities
                .firstWhere(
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
                .firstWhere((element) => element.name == kQuickPay);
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

        if (recordPtpMomEntity.selectDispositionEntity?.name ==
            kCollectPayment) {
          switch (recordPtpMomEntity.selectSubDispositionEntity?.actionCode) {
            case kCashActionCode:
            case kChequeActionCode:
            case kDdActionCode:
              await _restrictNonDigitalPayment(emit);
              break;

            default:
              break;
          }
        }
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
      case RecordPtpFieldSelect.deathCertificateImages:
        recordPtpMomEntity.selectedDeathCertificateImages =
            event.selectedDeathCertificateImages ?? [];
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
        recordPtpMomEntity.calenderDate = event.calenderDate;
        break;
      default:
        return;
    }

    _updateUIBasedOnFields(emit);
  }

  FutureOr<void> _collectPaymentProceed(
      RecordPtpCollectPaymentProceedEvent event,
      Emitter<RecordPtpDataState> emit) async {
    if (await recordPtpMomRepository.checkOnline() == false &&
        recordPtpMomEntity.selectDispositionEntity?.name == kCollectPayment &&
        recordPtpMomEntity.selectSubDispositionEntity?.name == kDynamicQR) {
      return emit(state.copyWith(
        showLoader: false,
        stateCounter: uniqueStateCounter(),
        recordPtpMomAlert: RecordPtpAlert(
          image: AppAsset.withdraw_prompt,
          title: noInternetConnection,
          description: kDynamicQRCodeNotAvailableInOffline,
          isPopToPrevious: false,
        ),
      ));
    }

    emit(state.copyWith(showLoader: true));
    final Result offlineResult =
        await recordPtpMomRepository.offlineRestriction();
    if (offlineResult is Fail) {
      var description = "";
      if (offlineResult.errorCode == "ER001") {
        description = kReceiptLimitExceededMsg.replaceAll(
            "{1}", "${DispositionConfig.kFEsOfflineNoOfRecipeCollectionLimit}");
      } else {
        description = kCashLimitExceededMsg.replaceAll("{1}",
            "${DispositionConfig.kFEsOfflineAmountCollectionLimit.amountInLacsString()}");
      }
      return emit(state.copyWith(
        stateCounter: uniqueStateCounter(),
        showLoader: false,
        recordPtpMomAlert: RecordPtpAlert(
          image: AppAsset.withdraw_prompt,
          title: kLimitExceeded,
          description: description,
          isPopToPrevious: false,
        ),
      ));
    }
    await _navigateToCollectPayment(emit);
  }

  Future<void> _navigateToCollectPayment(
      Emitter<RecordPtpDataState> emit) async {
    emit(state.copyWith(
      showLoader: false,
      collectPaymentScreenNavigation: true,
    ));
  }

  Future<void> _uploadMediaToS3() async {
    RecordPtpWhichForm? whichCase = recordPtpMomEntity.whichFormCase();
    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayVisit:
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          // data["vehicleImage"] = CommonUtils.convertImagesToBase64(recordPtpMomEntity.selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          //data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.followupVisit:
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          // data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.willNotPayCall:
        break;
      case RecordPtpWhichForm.willNotPayVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
              recordPtpMomEntity.selectedInsuranceClaimFormImages.isNotEmpty) {
            _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            //data["insuranceClaimFormImage"] = CommonUtils.convertImagesToBase64(selectedInsuranceClaimFormImages);
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          if (recordPtpMomEntity.selectedHaveSeenFIROption == kYes &&
              recordPtpMomEntity.selectedFIRImages.isNotEmpty) {
            _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            //data["fir"] = CommonUtils.convertImagesToBase64(selectedFIRImages);
          }
        }
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          //data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.canNotPayCall:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kCustomerExpired) {
          if (recordPtpMomEntity.selectedDeathCertificateImages.isNotEmpty) {
            _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            //data["deathCertificateImage"] = CommonUtils.convertImagesToBase64(selectedDeathCertificateImages);
          }
        }
        break;
      case RecordPtpWhichForm.canNotPayVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
              recordPtpMomEntity.selectedInsuranceClaimFormImages.isNotEmpty) {
            _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            //data["insuranceClaimFormImage"] = CommonUtils.convertImagesToBase64(selectedInsuranceClaimFormImages);
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          if (recordPtpMomEntity.selectedHaveSeenFIROption == kYes &&
              recordPtpMomEntity.selectedFIRImages.isNotEmpty) {
            _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            //data["fir"] = CommonUtils.convertImagesToBase64(selectedFIRImages);
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kCustomerExpired) {
          if (recordPtpMomEntity.selectedDeathCertificateImages.isNotEmpty) {
            _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            //data["deathCertificateImage"] = CommonUtils.convertImagesToBase64(selectedDeathCertificateImages);
          }
        }
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          //data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.customerNonContactableVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kDoorLocked) {
          _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          //data["imageProof"] = CommonUtils.convertImagesToBase64(selectedProofOfImages);
          if (recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
            _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            //data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerNotAvailableAddress ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerOutOFStation ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerNotTrackableAndVehicleTraceable) {
          if (recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
            _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            // data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
          }
        }
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerCall:
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerVisit:
        if (recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          //data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.sendPaymentLinkCall:
        break;
      case RecordPtpWhichForm.sendPaymentLinkVisit:
        if (recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          // data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.collectPaymentVisit:
        if (recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          var files = _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          // data["vehicleImage"] = CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      default:
        break;
    }
  }

  Future<List<MediaUploadEntity>> _uploadMediaFiles(List<XFile> imagesList) async {
    List<MediaUploadEntity> uploadedMediaEntity = [];
    List<Future<Result<MediaUploadEntity>>> uploadMedia = [];
    for (var image in imagesList) {
      String base64 = CommonUtils.getImageToBase64(image);
      String? fileType = image.mimeType;
      String fileName = image.name;
      uploadMedia.add(recordPtpMomRepository.getMediaUploadDetails(
          mediaUploadRequestEntity: MediaUploadRequestEntity(
              name: fileName, content: base64, extension: fileType)));
    }

    Future.wait([...uploadMedia]).then((results) => results.forEach((result) {
          if (result is Success<MediaUploadEntity>) {
            uploadedMediaEntity.add(result.data);
          }
        }));

    return uploadedMediaEntity;
  }

  FutureOr<void> _submitButtonClicked(
      RecordPtpFieldSubmitEvent event, Emitter<RecordPtpDataState> emit) async {
    emit(state.copyWith(showLoader: true));
    _uploadMediaToS3();
    /*final Result<RecordPtpResponseModel> result = await recordPtpMomRepository
        .recordPtpMom(recordPtpEntity: recordPtpMomEntity);
    if (result is Success<RecordPtpResponseModel>) {
      handleRecordPtpSuccess(emit, result);
    } else if (result is Fail) {
      handleRecordPtpMomFailure(emit, result as Fail);
    }*/
  }

  void handleRecordPtpMomFailure(
      Emitter<RecordPtpDataState> emit, Fail result) {
    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      showLoader: false,
      recordPtpMomAlert: RecordPtpAlert(
          image: AppAsset.document_failed,
          title: kPtpSubmitFailureMessage,
          description: ""),
    ));
  }

  void handleRecordPtpSuccess(Emitter<RecordPtpDataState> emit,
      Success<RecordPtpResponseModel> result) {
    Map<String, dynamic> map = _getDialogData(
        recordPtpMomEntity.selectDispositionEntity?.name,
        recordPtpMomEntity.allocatedAccountEntity?.lineOfBusiness == kBFE
            ? date_time_helper.DateTimeHelper.changeDateFormatRecordPtpPopup(
                date_time_helper.DateTimeHelper.getDateFromString(
                    recordPtpMomEntity.calenderDate))
            : date_time_helper.DateTimeHelper.changeDateFormatRecordPtpPopup(
                recordPtpMomEntity.date));

    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      showLoader: false,
      recordPtpMomAlert: RecordPtpAlert(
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

  void _updateUIBasedOnFields(Emitter<RecordPtpDataState> emit,
      {bool isShowLoader = false}) {
    bool isValid = validateFields();
    recordPtpMomEntity.isSubmitEnable = isValid;
    RecordPtpDataState newState =
        getCurrentFieldState(isShowLoader: isShowLoader);
    emit(newState);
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
        (recordPtpMomEntity.selectVehicleWithEntity == null)) {
      return false;
    }
    return true;
  }

  bool validateCollectPaymentWithCash() {
    return (recordPtpMomEntity.selectSubDispositionEntity?.name == kCash &&
            ((recordPtpMomEntity.allocatedAccountEntity?.currentDemand ?? 0) >=
                DispositionConfig.kDailyCashCollectionLimit))
        ? false
        : true;
  }

  bool validateInsurancePending() {
    bool isSubDispositionValid = validateSubDisposition();
    bool isHaveYouSeenInsuranceClaimFormValid =
        validateHaveInsuranceClaimForm();
    bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
    if (isHaveYouSeenTheVehicleValid) {
      bool isVehicleValid = validateVehicleWith();
      return isSubDispositionValid &&
          isHaveYouSeenInsuranceClaimFormValid &&
          isVehicleValid;
    }
    return isSubDispositionValid &&
        isHaveYouSeenInsuranceClaimFormValid &&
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
    bool isDateValid = validatePTPDate();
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
        bool isDateValid = validatePTPDate();
        bool isAddressValid = validateAddress();
        return isAmountValid && isDateValid && isAddressValid;
      case RecordPtpWhichForm.promiseToPayWalkInBranchCall:
        bool isAmountValid = validateAmount();
        bool isDateValid = validatePTPDate();
        return isAmountValid && isDateValid;
      case RecordPtpWhichForm.followupCall:
        bool isContactValid = validateContact();
        if (recordPtpMomEntity.allocatedAccountEntity?.lineOfBusiness == kBFE) {
          bool isCalenderDateValid = validateCalenderDate();
          return isCalenderDateValid && isContactValid;
        } else {
          bool isDateValid = validatePTPDate();
          return isDateValid && isContactValid;
        }
      case RecordPtpWhichForm.promiseToPayVisit:
        return validatePromisePayVisit();
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
        bool isAmountValid = validateAmount();
        bool isDateValid = validatePTPDate();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        if (isHaveYouSeenTheVehicleValid) {
          bool isVehicleValid = validateVehicleWith();
          return isAmountValid && isDateValid && isVehicleValid;
        }
        return isAmountValid && isDateValid && isHaveYouSeenTheVehicleValid;
      case RecordPtpWhichForm.followupVisit:
        bool isAddressValid = validateAddress();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        bool isValidateDate;
        if (recordPtpMomEntity.allocatedAccountEntity?.lineOfBusiness == kBFE) {
          isValidateDate = validateCalenderDate();
        } else {
          isValidateDate = validatePTPDate();
        }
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
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          return validateVehicleTheftStolen();
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kVehicleSeized ||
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
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          return validateVehicleTheftStolen();
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kVehicleSeized ||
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
      default:
        break;
    }
    return false;
  }

  void _getContactNumberText() {
    recordPtpMomEntity.contactNumberText =
        recordPtpMomEntity.selectedPhoneIndex != -1
            ? (recordPtpMomEntity
                .allocatedAccountEntity
                ?.contactNumberList?[recordPtpMomEntity.selectedPhoneIndex!]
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
            recordPtpMomEntity.allocatedAccountEntity?.lineOfBusiness == kBFE
                ? kNextOneMonth
                : kNextEightDays,
            DateTime.now(),
            recordPtpMomEntity.allocatedAccountEntity?.lineOfBusiness == kBFE
                ? false
                : true);
    return datetimeValuesList;
  }

  RecordPtpDataState getCurrentFieldState({bool isShowLoader = false}) {
    _getAddressText();
    _getContactNumberText();
    return RecordPtpDataState(
      stateCounter: uniqueStateCounter(),
      recordPtpEntity: recordPtpMomEntity,
      ptpMomState: RecordPtpStateStatus.updateField,
      fieldError: fieldError,
      showLoader: isShowLoader,
    );
  }

  FutureOr<void> _restrictNonDigitalPayment(emit) async {
    if (unDepositedPaymentsListEntity.isNotEmpty) {
      String errMsg = _getRestrictionMsg(unDepositedPaymentsListEntity);
      if (errMsg.isNotEmpty) {
        emit(state.copyWith(
            unDepositedPaymentsErrMsg: errMsg,
            showLoader: false,
            isUnDepositedPayments: true));
        recordPtpMomEntity.selectSubDispositionEntity = null;
      }
    }
  }

  String _getRestrictionMsg(
      List<UnDepositedPaymentsEntity> unDepositedPaymentsListEntity) {
    List<UnDepositedPaymentsEntity> cashUnDepositedPayments = [];
    List<UnDepositedPaymentsEntity> chequeDdUnDepositedPayments = [];
    DateTime? cashOldestReceiptDate;
    DateTime? chequeDdOldestReceiptDate;
    bool showCashErrMsg = false;
    bool showChequeDdErrMsg = false;
    String errorMessage = "";

    cashUnDepositedPayments = unDepositedPaymentsListEntity
        .where((element) =>
            element.paymentMode?.toLowerCase() == kCash.toLowerCase())
        .toList();
    chequeDdUnDepositedPayments = unDepositedPaymentsListEntity
        .where((element) =>
            element.paymentMode?.toLowerCase() == kDd.toLowerCase() ||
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
            PtpConfig.cashDueDayMaxLimit) {
      showCashErrMsg = true;
    }
    if (chequeDdOldestReceiptDate != null &&
        chequeDdOldestReceiptDate.difference(DateTime.now()).inDays.abs() >
            PtpConfig.chequeDdDueDayMaxLimit) {
      showChequeDdErrMsg = true;
    }
    if (showCashErrMsg && showChequeDdErrMsg) {
      errorMessage = kDueDayErrorMessage;
    } else if (showCashErrMsg) {
      errorMessage = kCashDueDayErrorMessage;
    } else if (showChequeDdErrMsg) {
      errorMessage = kChequeDdDueDayErrorMessage;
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
