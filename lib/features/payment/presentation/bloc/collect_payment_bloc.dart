import "dart:async";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:database/collection/remote_config/remote_config_db_source_impl.dart";
import "package:database/master/tables/bank_master.dart";
import "package:database/user/user_access_db.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/user_session_info.dart";
import "../../../../network/network_service.dart";
import "../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../common/master_config.dart";
import "../../../common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../../common/services/domain/repository/remote_config_repository.dart";
import "../../../common/services/remote_config/remote_config_manager.dart";
import "../../../common/user/data/models/user_info_response_model.dart";
// import "../../../common/user/data/models/user_lmsfinnoneaccess_reponse_model.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../common/user/user_info_imports.dart";
import "../../../common/user_location/data/local/user_location_db_data_source.dart";
import "../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "../../../disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../disposition/record_ptp/domain/repositories/record_ptp_repository_manager.dart";
import "../../data/datasource/remote/collect_payment_api.dart";
import "../../data/model/collect_payment_res_model.dart";
import "../../data/repository_impl/payment_repository_manager_impl.dart";
import "../../domain/entities/collect_payment_entity.dart";
import "../../domain/entities/collect_payment_enum.dart";
import "../../domain/entities/denomination_entity.dart";
import "../../domain/entities/source_of_fund_entity.dart";
import "../../domain/entities/transaction_error_entity.dart";
import "../../domain/entities/transaction_type_entity.dart";
import "../../domain/repositories/payment_repository_manager.dart";
import "package:collection/collection.dart";

part "collect_payment_event.dart";

part "collect_payment_state.dart";

class CollectPaymentBloc
    extends Bloc<CollectPaymentEvent, CollectPaymentDataState> {
  late CollectionPaymentEntity paymentEntity;
  late RecordPtpRepositoryManager recordPtpMomRepository;
  late PaymentRepositoryManager paymentRepository;
  bool isValidIfsc = false;
  late SystemStatusManager systemStatusManager;
  late UserLocationDbDataSourceImpl userLocationDbDataSourceImpl;
  late AllocatedAccountsRepository allocatedAccountsRepository;
  late RemoteConfigRepository remoteConfigRepository;

  int sourceOfFundCash = 0;
  int sourceOfFundCheque = 0;
  int sourceOfFundDD = 0;
  int sourceOfFundDynamicQR = 0;
  CollectPaymentBloc(
      {RecordPtpRepositoryManager? recordPtpMomRepository,
      PaymentRepositoryManager? paymentRepository,
      UserLocationDbDataSourceImpl? userLocationDbDataSourceImpl,
      AllocatedAccountsRepository? allocatedAccountsRepository,
      RemoteConfigRepository? remoteConfigRepository,
      UserInfoRepository? userInfoRepository,
      SystemStatusManager? systemStatusManager})
      : super(CollectPaymentDataState()) {
    on<InitialCollectPaymentEvent>(_initialSetup);
    on<CollectPaymentFieldChangeEvent>(_getFieldChange);
    on<SearchIfscCodeEvent>(_searchIfscCode);
    on<SubmitCollectPaymentEvent>(_onCheckAllDeniedRestriction);
    on<TransactionListEvent>(_transactionList);
    on<DenominationListEvent>(_denominationList);
    on<FailurePaymentEvent>(_failurePayment);
    on<PaymentOverDueInfoTappedEvent>(_infoButtonClicked);
    on<AddNewContactEvent>(_onContactToADD);
    on<DisableSubmitButtonEvent>(_disableSubmitButton);
    on<SourceOfFund>(_selectSourceOfFund);
    state.userInfoEntity = UserSessionInfo().userInfoEntity;
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    this.paymentRepository = paymentRepository ??
        PaymentRepositoryManagerImpl(
          networkInfo: NetworkConnectivityInfo(),
          paymentApi: CollectPaymentApi(CollectionNetworkClient().dio),
        );

    this.recordPtpMomRepository = recordPtpMomRepository ??
        RecordPtpRepositoryManagerImpl(
          networkInfo: NetworkConnectivityInfo(),
          recordPtpMomApi: RecordPtpApi(CollectionNetworkClient().dio),
        );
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
    this.userLocationDbDataSourceImpl =
        userLocationDbDataSourceImpl ?? UserLocationDbDataSourceImpl();
    this.remoteConfigRepository = remoteConfigRepository ??
        RemoteConfigRepositoryImpl(
            remoteConfigDataDBSource: RemoteConfigDataDBSourceImpl(
                buildNumber: databaseSchemaVersion),
            remoteConfigManager: RemoteConfigManager.shared);
  }

  FutureOr<void> _disableSubmitButton(DisableSubmitButtonEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    emit(state.copyWith(
        key: UniqueKey(),
        showLoader: true,
        isSubmitEnable: false,
        showMessage: ""));
  }

  FutureOr<void> _onCheckAllDeniedRestriction(SubmitCollectPaymentEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    await systemStatusManager.requestAllRestrictions();
    final deniedRestrictions =
        systemStatusManager.permanentlyDeniedMandatoryRestrictions();
    if (deniedRestrictions.isNotEmpty) {
      emit(state.copyWith(
        key: UniqueKey(),
        showLoader: false,
        isSubmitEnable: true,
        showMessage: "",
        restriction: deniedRestrictions,
      ));
    } else {
      await _submitCollectPayment(event, emit);
    }
  }

  FutureOr<void> _failurePayment(
      FailurePaymentEvent event, Emitter<CollectPaymentDataState> emit) async {
    emit(state.copyWith(
        key: UniqueKey(),
        showLoader: false,
        isSubmitEnable: true,
        showMessage: "",
        succesAlert: false));
  }

  FutureOr<void> _infoButtonClicked(PaymentOverDueInfoTappedEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    emit(state.copyWith(
        key: UniqueKey(), showInfoView: !(state.showInfoView ?? false)));
  }

  List<TransactionTypeData> getDueFinoneTransactionList() {
    var subDisposition =
        paymentEntity.recordPtpEntity.selectSubDispositionEntity?.name ?? "";
    var list = CommonUtils.getFinoneDueTransactionModeDropDownValue(
        subDisposition: subDisposition);
    if (list.isNotEmpty) {
      return [
        TransactionTypeData(
            name: CommonUtils.getFinoneDueTransactionModeDropDownValue(
                    subDisposition: subDisposition)
                .first
                .name,
            value: CommonUtils.getAmount(
                transactionType:
                    CommonUtils.getFinoneDueTransactionModeDropDownValue(
                            subDisposition: subDisposition)
                        .first
                        .name,
                recordPtpEntity: paymentEntity.recordPtpEntity),
            code: 0),
      ];
    }
    return [];
  }

  FutureOr<void> _transactionList(
      TransactionListEvent event, Emitter<CollectPaymentDataState> emit) async {
    if (event.isAdd) {
      state.paymentEntity?.transactionList?.add(event.value!);
      state.paymentEntity?.isAddTransactionButtonVisible =
          (event.listLength != 1);
    }
    if (event.isDelete) {
      state.paymentEntity?.isAddTransactionButtonVisible = true;
      paymentEntity.transactionList
          ?.removeWhere((item) => item.name == event.value?.name);
    }
  }

  FutureOr<void> _denominationList(DenominationListEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    if (event.isAdd) {
      state.paymentEntity?.denominationList
          ?.add(DenominationEntity(event.value, 0, 0));
    }
    if (event.isDelete) {
      paymentEntity.denominationList
          ?.removeWhere((item) => item.value == event.value);
    }
  }

  int getLengthOfTransactionList() {
    return paymentEntity.transactionList?.length ?? 0;
  }

  FutureOr<void> _submitCollectPayment(SubmitCollectPaymentEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    if (paymentEntity.recordPtpEntity.longitude == null ||
        paymentEntity.recordPtpEntity.latitude == null) {
      final position = await CommonUtils.getCurrentPosition();
      if (position != null) {
        paymentEntity.recordPtpEntity.latitude = position.latitude;
        paymentEntity.recordPtpEntity.longitude = position.longitude;
      }
    }
    final UserInfoEntity userInfoEntity = UserSessionInfo().userInfoEntity;
    paymentEntity.branchId = userInfoEntity.branchCode;

    if (getLengthOfTransactionList() != 0) {
      for (var i = 0; i < getLengthOfTransactionList(); i++) {
        paymentEntity.transactionList?[i].dueAmount = CommonUtils.getAmount(
            transactionType: paymentEntity.transactionList?[i].name ?? "",
            recordPtpEntity: paymentEntity.recordPtpEntity);
      }
    }

    if (paymentEntity.recordPtpEntity.allocatedAccountEntity?.accountType ==
        kAutofin) {
      paymentEntity.depositorName = userInfoEntity.name;
      paymentEntity.depositorMobileNumber = userInfoEntity.mobileNo;
      AddressEntity? addressEntity = paymentEntity
          .recordPtpEntity.allocatedAccountEntity?.addressEntity
          ?.firstWhereOrNull(
              (element) => (element.primaryBorrowerAddressType == kPermanent));
      paymentEntity.customerState = addressEntity?.state;
    }

    if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
        .contains(kDynamicQR)) {
      if (event.callRecordMomApi) {
        await callRecordMom(emit);
      } else {
        emit(state.copyWith(
            key: UniqueKey(),
            showLoader: false,
            isSubmitEnable: true,
            showMessage: "",
            showDynamicQrCode: true));
      }
    } else {
      double currentDayTotalCollectedPayment =
          (paymentEntity.recordPtpEntity.totalConsumedLimit?.toDouble() ?? 0) +
              (paymentEntity.totalTransactionAmount ?? 0);
      if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name ==
              kCash &&
          (currentDayTotalCollectedPayment >
              MasterConfig.dataConfig.kDailyCashCollectionLimit)) {
        emit(state.copyWith(
            key: UniqueKey(),
            showLoader: false,
            isSubmitEnable: true,
            succesAlert: false,
            allowedAmount: (MasterConfig.dataConfig.kDailyCashCollectionLimit -
                    (paymentEntity.recordPtpEntity.totalConsumedLimit ?? 0))
                .toString(),
            showClusterLimitError: true,
            showMessage: ""));
      } else {
        await callSubmitApi(emit);
      }
    }
  }

  FutureOr<void> callRecordMom(Emitter<CollectPaymentDataState> emit) async {
    paymentEntity.recordPtpEntity.transactionType =
        paymentEntity.transactionList;
    final Result result = await recordPtpMomRepository.recordPtpMom(
        recordPtpEntity: paymentEntity.recordPtpEntity);
    if (result is Success<RecordPtpResponseModel>) {
      await handleRecordPtpMomSuccess(emit, result.data);
      await updateInvalidContactStatusToDB();
    } else if (result is Fail) {
      await handleCollectPaymentFailure(emit, result.errorMessage ?? "");
    }
  }

  Future<void> updateInvalidContactStatusToDB() async {
    ContactNumberEntity? contactNumberList =
        paymentEntity.recordPtpEntity.selectedPhoneIndex != -1
            ? (paymentEntity
                    .recordPtpEntity.allocatedAccountEntity?.contactNumberList?[
                paymentEntity.recordPtpEntity.selectedPhoneIndex ?? 0])
            : null;
    if (contactNumberList != null) {
      if (contactNumberList.isInvalidContactNumber ?? false) {
        await allocatedAccountsRepository.updateAllocatedAccounts(
            hpaNumber: paymentEntity.recordPtpEntity.allocatedAccountEntity
                    ?.loanAccountNumber ??
                "",
            contactNumberId: contactNumberList.id,
            invalidContactNumberStatus: false);
      }
    }
  }

  FutureOr<void> handleRecordPtpMomSuccess(
      Emitter<CollectPaymentDataState> emit,
      RecordPtpResponseModel recordPtpResponseModel) async {
    emit(state.copyWith(
        key: UniqueKey(),
        showLoader: false,
        isSubmitEnable: true,
        succesAlert: true,
        showMessage: ""));
  }

  FutureOr<void> callSubmitApi(Emitter<CollectPaymentDataState> emit) async {
    final position = await CommonUtils.getCurrentPosition();
    if (position != null) {
      userLocationDbDataSourceImpl.storeUserLocationData(
          latitude: position.latitude,
          longitude: position.longitude,
          currentDate: DateTime.now());
    }
    final Result result =
        await paymentRepository.submitCollectPayment(paymentEntity);
    if (result is Success<CollectPaymentResponseModel>) {
      await handleCollectPaymentSuccess(emit, result.data);
      await updateInvalidContactStatusToDB();
    } else if (result is Fail) {
      await handleCollectPaymentFailure(emit, result.errorMessage ?? "");
    }
  }

  FutureOr<void> handleCollectPaymentFailure(
      Emitter<CollectPaymentDataState> emit, String errorMessage) async {
    emit(state.copyWith(
        key: UniqueKey(),
        showLoader: false,
        isSubmitEnable: true,
        succesAlert: false,
        showMessage: ""));
  }

  FutureOr<void> handleCollectPaymentSuccess(
      Emitter<CollectPaymentDataState> emit,
      CollectPaymentResponseModel collectPaymentResponseModel) async {
    emit(state.copyWith(
        key: UniqueKey(),
        showLoader: false,
        isSubmitEnable: true,
        succesAlert: true,
        showMessage: ""));
  }

  FutureOr<void> _searchIfscCode(
      SearchIfscCodeEvent event, Emitter<CollectPaymentDataState> emit) async {
    final BankMasterDB? bankMasterDB =
        await paymentRepository.getBankInBankMasterDb(event.ifscCode);
    if (bankMasterDB != null) {
      isValidIfsc = true;
      paymentEntity.bankName = bankMasterDB.bankName;
      paymentEntity.branchName = bankMasterDB.bankBranch;
      // paymentEntity.branchId = bankMasterDB.bankGroup;
    } else {
      isValidIfsc = false;
    }
    _checkValidationsAndEmit(emit);
  }

  FutureOr<void> _initialSetup(InitialCollectPaymentEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    sourceOfFundCash = ((await remoteConfigRepository.getRemoteConfigData())
                .sourceOfFundAmountCash ??
            null) ??
        0;
    sourceOfFundCheque = ((await remoteConfigRepository.getRemoteConfigData())
                .sourceOfFundAmountCheque ??
            null) ??
        0;
    sourceOfFundDD = ((await remoteConfigRepository.getRemoteConfigData())
                .sourceOfFundAmountDD ??
            null) ??
        0;

    sourceOfFundDynamicQR =
        ((await remoteConfigRepository.getRemoteConfigData())
                    .sourceOfFundAmountDynamicQR ??
                null) ??
            0;
    paymentEntity =
        CollectionPaymentEntity(recordPtpEntity: event.recordPtpEntity!);
    paymentEntity.sourceOfFund = MasterConfig.dataConfig.souceOfFund;
    paymentEntity.isAddTransactionButtonVisible = !paymentEntity
        .recordPtpEntity.selectSubDispositionEntity!.name
        .contains(kDynamicQR);

    if ((getTransactionTypeAmount(transactionType: kInstallmentAmount)) >
            getLimitOfMode() ||
        handleContractSourceOfFundEligible()) {
      sourceOfFundInitailSetup();
    }

    paymentEntity.transactionList = getTransactionDropDownValue();
    paymentEntity.dueFinonetransactionList = getDueFinoneTransactionList();
    paymentEntity.denominationList = [DenominationEntity("500", 0, 0)];
    emit(state.copyWith(key: UniqueKey(), paymentEntity: paymentEntity));
  }

  int getLimitOfMode() {
    if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
        .contains(kCash)) {
      return sourceOfFundCash;
    } else if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
        .contains(kCheque)) {
      return sourceOfFundCheque;
    } else if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
        .contains(kDD)) {
      return sourceOfFundDD;
    } else if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
        .contains(kDynamicQR)) {
      return sourceOfFundDynamicQR;
    } else {
      paymentEntity.sourceOfFundEntity = null;
    }
    return 0;
  }

  void sourceOfFundInitailSetup() {
    if (paymentEntity.sourceOfFund != null ||
        (paymentEntity.sourceOfFund?.isNotEmpty ?? false)) {
      paymentEntity.sourceOfFundEntity = SourceOfFundEntity(
          code: paymentEntity.sourceOfFund?.first.code,
          value: paymentEntity.sourceOfFund?.first.value);
      paymentEntity.isSourceOfFundEnable = true;
    }
  }

  List<TransactionTypeData> getAutoFinTransactionList() {
    final UserInfoEntity userInfoEntity = UserSessionInfo().userInfoEntity;
    if (paymentEntity.recordPtpEntity.isAccountBadDebt ?? false) {
      return getBadDebtTransactionDropdownValue(
          transactionMode:
              paymentEntity.recordPtpEntity.selectSubDispositionEntity?.name ??
                  "");
    } else if (paymentEntity.recordPtpEntity.isAccountDisposalLoss) {
      return getDisposalLossTransactionDropdownValue(
          transactionMode:
              paymentEntity.recordPtpEntity.selectSubDispositionEntity?.name ??
                  "");
    } else {
      return getAutoFinTransactionModeDropDownValue();
    }
  }

  List<TransactionTypeData> getAutoFinTransactionModeDropDownValue() {
    var subDisposition =
        paymentEntity.recordPtpEntity.selectSubDispositionEntity?.name ?? "";
    var list = CommonUtils.getAutoFinTransactionModeDropDownValue(
        subDisposition: subDisposition);
    if (list.isNotEmpty) {
      return [
        TransactionTypeData(
            name: CommonUtils.getAutoFinTransactionModeDropDownValue(
                    subDisposition: subDisposition)
                .first
                .name,
            value: CommonUtils.getAmount(
                transactionType:
                    CommonUtils.getAutoFinTransactionModeDropDownValue(
                            subDisposition: subDisposition)
                        .first
                        .name,
                recordPtpEntity: paymentEntity.recordPtpEntity),
            code: 0),
      ];
    } else {
      var list = CommonUtils.getAutoFinTransactionList();
      if (list.isNotEmpty) {
        return [
          TransactionTypeData(
              name: CommonUtils.getAutoFinTransactionList().first.name,
              value: CommonUtils.getAmount(
                  transactionType:
                      CommonUtils.getAutoFinTransactionList().first.name,
                  recordPtpEntity: paymentEntity.recordPtpEntity),
              code: 0),
        ];
      }
    }
    return list;
  }

  List<TransactionTypeData> getFinoneTransactionModeDropDownValue() {
    var subDisposition =
        paymentEntity.recordPtpEntity.selectSubDispositionEntity?.name ?? "";
    var list = CommonUtils.getFinoneTransactionModeDropDownValue(
        subDisposition: subDisposition);
    if (list.isNotEmpty) {
      return [
        TransactionTypeData(
            name: CommonUtils.getFinoneTransactionModeDropDownValue(
                    subDisposition: subDisposition)
                .first
                .name,
            value: CommonUtils.getAmount(
                transactionType:
                    CommonUtils.getFinoneTransactionModeDropDownValue(
                            subDisposition: subDisposition)
                        .first
                        .name,
                recordPtpEntity: paymentEntity.recordPtpEntity),
            code: 0),
      ];
    } else {
      var list = CommonUtils.getFinOneTransactionList();
      if (list.isNotEmpty) {
        return [
          TransactionTypeData(
              name: CommonUtils.getFinOneTransactionList().first.name,
              value: CommonUtils.getAmount(
                  transactionType:
                      CommonUtils.getFinOneTransactionList().first.name,
                  recordPtpEntity: paymentEntity.recordPtpEntity),
              code: 0),
        ];
      }
    }
    return list;
  }

  List<TransactionTypeData> getTransactionDropDownValue() {
    if (paymentEntity.recordPtpEntity.allocatedAccountEntity?.accountType ==
        kAutofin) {
      return getAutoFinTransactionList();
    } else {
      return getFinoneTransactionModeDropDownValue();
    }
  }

  List<TransactionTypeData> getBadDebtTransactionDropdownValue(
      {required String transactionMode}) {
    var list = CommonUtils.getAutoFinTransactioBadDebtList(
        transactionMode: transactionMode);
    if (list.isNotEmpty) {
      return [
        TransactionTypeData(
            name: CommonUtils.getAutoFinTransactioBadDebtList(
                    transactionMode: transactionMode)
                .first
                .name,
            value: CommonUtils.getAmount(
                transactionType: CommonUtils.getAutoFinTransactioBadDebtList(
                        transactionMode: transactionMode)
                    .first
                    .name,
                recordPtpEntity: paymentEntity.recordPtpEntity),
            code: 0)
      ];
    }
    return [];
  }

  List<TransactionTypeData> getDisposalLossTransactionDropdownValue(
      {required String transactionMode}) {
    var list = CommonUtils.getAutoFinTransactionListForDisposalLoss(
        transactionMode: transactionMode);
    if (list.isNotEmpty) {
      return [
        TransactionTypeData(
            name: list.first.name,
            value: CommonUtils.getAmount(
                transactionType: list.first.name,
                recordPtpEntity: paymentEntity.recordPtpEntity),
            code: 0)
      ];
    }
    return [];
  }

  bool handleContractSourceOfFundEligible() {
    if (paymentEntity.recordPtpEntity.allocatedAccountEntity?.contractStatus ==
            kDL ||
        paymentEntity.recordPtpEntity.allocatedAccountEntity?.contractStatus ==
            kBadDebt) {
      return false;
    }
    return true;
  }

  bool handleTransactionTypeForSOF() {
    for (TransactionTypeData value in paymentEntity.transactionList ?? []) {
      if (value.name == kSettlementPreclosureAmount) {
        return false;
      }
    }
    return true;
  }

  FutureOr<void> _getFieldChange(CollectPaymentFieldChangeEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    switch (event.selectField) {
      case CollectPaymentEnum.denominationList:
        {
          paymentEntity.totalNoteAndCoins = paymentEntity.denominationList
              ?.fold<int>(0, (sum, item) => sum + item.quantity);
          paymentEntity.totalReceivedAmount = paymentEntity.denominationList
              ?.fold<double>(0, (sum, item) => sum + item.total);
          paymentEntity.amountToBeReturned =
              paymentEntity.totalReceivedAmount! >
                      paymentEntity.totalTransactionAmount!
                  ? (paymentEntity.totalReceivedAmount! -
                      paymentEntity.totalTransactionAmount!)
                  : 0;
          break;
        }
      case CollectPaymentEnum.transactionList:
        {
          paymentEntity.isSourceOfFundEnable = false;
          if (paymentEntity
                      .recordPtpEntity.allocatedAccountEntity?.accountType ==
                  kFinnone &&
              state.paymentEntity?.transactionList?.length == 1) {
            var list = CommonUtils.getFinoneNonDueTransactionModeDropDownValue(
                subDisposition: paymentEntity
                        .recordPtpEntity.selectSubDispositionEntity?.name ??
                    "");
            if (list.isNotEmpty) {
              for (var item in list) {
                if (item.name ==
                    state.paymentEntity?.transactionList?.first.name) {
                  state.paymentEntity?.isAddTransactionButtonVisible = false;
                  break;
                } else {
                  state.paymentEntity?.isAddTransactionButtonVisible = true;
                }
              }
            }
          }

          paymentEntity.totalTransactionAmount = paymentEntity.transactionList
                  ?.fold<double>(0, (sum, item) => sum + item.value) ??
              0;

          if (handleContractSourceOfFundEligible() &&
              handleTransactionTypeForSOF()) {
            if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
                    .contains(kCash) &&
                (state.paymentEntity?.totalTransactionAmount?.toDouble() ??
                        0.0) >
                    sourceOfFundCash) {
              paymentEntity.isSourceOfFundEnable = true;
            } else if (paymentEntity
                    .recordPtpEntity.selectSubDispositionEntity!.name
                    .contains(kCheque) &&
                (state.paymentEntity?.totalTransactionAmount?.toDouble() ??
                        0.0) >
                    sourceOfFundCheque) {
              paymentEntity.isSourceOfFundEnable = true;
            } else if (paymentEntity
                    .recordPtpEntity.selectSubDispositionEntity!.name
                    .contains(kDD) &&
                (state.paymentEntity?.totalTransactionAmount?.toDouble() ??
                        0.0) >
                    sourceOfFundDD) {
              paymentEntity.isSourceOfFundEnable = true;
            } else if (paymentEntity
                    .recordPtpEntity.selectSubDispositionEntity!.name
                    .contains(kDynamicQR) &&
                (state.paymentEntity?.totalTransactionAmount?.toDouble() ??
                        0.0) >
                    sourceOfFundDynamicQR) {
              paymentEntity.isSourceOfFundEnable = true;
            }
          } else {
            paymentEntity.isSourceOfFundEnable = true;
          }

          paymentEntity.amountToBeReturned =
              paymentEntity.totalReceivedAmount! >
                      paymentEntity.totalTransactionAmount!
                  ? (paymentEntity.totalReceivedAmount! -
                      paymentEntity.totalTransactionAmount!)
                  : 0;
          break;
        }
      case CollectPaymentEnum.calenderDate:
        {
          paymentEntity.calenderDate = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.accountHolderName:
        {
          paymentEntity.accountHolderName = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.accountNumber:
        {
          paymentEntity.accountNumber = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.confirmAccountNumber:
        {
          paymentEntity.confirmAccountNumber = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.ddChequeNumber:
        {
          if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
              .contains(kCheque)) {
            paymentEntity.chequeNumber = event.selectedFieldValue ?? "";
          } else if (paymentEntity
              .recordPtpEntity.selectSubDispositionEntity!.name
              .contains(kDD)) {
            paymentEntity.ddNumber = event.selectedFieldValue ?? "";
          }
          break;
        }
      case CollectPaymentEnum.ifsc:
        {
          paymentEntity.ifsc = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.contact:
        {
          state.paymentEntity?.recordPtpEntity.selectedPhoneIndex =
              event.selectedContactNumberIndex;
          final contactNumberList = _getContacts();
          _getContactNumberText(contactNumberList);
          break;
        }
      case CollectPaymentEnum.totalTransactionAmount:
        // TODO: Handle this case.
        break;
      default:
        break;
    }
    _checkValidationsAndEmit(emit);
  }

  List<ContactNumberEntity>? _getContacts() {
    if (paymentEntity.recordPtpEntity.isContactUnverified) {
      return paymentEntity
          .recordPtpEntity.allocatedAccountEntity?.contactNumberList
          ?.where(
            (element) =>
                element.isUnverified ??
                false == paymentEntity.isContactUnverified,
          )
          .toList();
    } else {
      return paymentEntity
          .recordPtpEntity.allocatedAccountEntity?.contactNumberList
          ?.where(
            (element) =>
                element.isUnverified == null ||
                !(element.isUnverified ??
                    false == paymentEntity.isContactUnverified),
          )
          .toList();
    }
  }

  void _getContactNumberText(List<ContactNumberEntity>? contactNumberList) {
    paymentEntity.recordPtpEntity.contactNumberText =
        paymentEntity.recordPtpEntity.selectedPhoneIndex != -1
            ? (contactNumberList?[
                    paymentEntity.recordPtpEntity.selectedPhoneIndex ?? 0]
                .phoneNumber)
            : "";
  }

  void _checkValidationsAndEmit(Emitter<CollectPaymentDataState> emit) {
    List<CollectionPaymentFieldError>? listCollectionPaymentFieldError = [];
    bool isDataValid = true;

    isDataValid =
        paymentEntity.recordPtpEntity.selectedPhoneIndex == -1 ? false : true;

    if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
        .contains(kCash)) {
      if (paymentEntity.denominationList != null &&
          paymentEntity.denominationList?.isNotEmpty == true) {
        for (var i = 0; i < paymentEntity.denominationList!.length; i++) {
          if (paymentEntity.denominationList![i].quantity == 0) {
            isDataValid = false;
            break;
          }
        }
      } else {
        isDataValid = false;
      }

      if ((paymentEntity.totalTransactionAmount ?? 0.0) >
          MasterConfig.dataConfig.kDailyCashCollectionLimit) {
        isDataValid = false;
        CollectionPaymentFieldError collectionPaymentFieldError =
            CollectionPaymentFieldError(
                errorMessage: kDailyCashLimitCollectPaymentErrorMessage(),
                collectPaymentEnum: CollectPaymentEnum.totalTransactionAmount);
        listCollectionPaymentFieldError.add(collectionPaymentFieldError);
      }

      if ((paymentEntity.totalReceivedAmount ?? 0) <
          (paymentEntity.totalTransactionAmount ?? 0)) {
        isDataValid = false;
      }
    }

    if (paymentEntity.transactionList != null &&
        paymentEntity.transactionList?.isNotEmpty == true) {
      for (var i = 0; i < paymentEntity.transactionList!.length; i++) {
        paymentEntity.transactionList?[i].transactionErrorMessage = "";
        if (paymentEntity.transactionList![i].value == 0) {
          isDataValid = false;
          continue;
        }

        TransactionErrorData transactionErrorData =
            validateTransactionTypeAmount(
                transactionType: paymentEntity.transactionList?[i].name ?? "",
                amount: paymentEntity.transactionList?[i].value ?? 0.0);

        if (transactionErrorData.isValid == false) {
          isDataValid = false;
        }

        paymentEntity.transactionList![i].transactionErrorMessage =
            transactionErrorData.isValid == true
                ? ""
                : transactionErrorData.transactionErrorMessage;
      }
    } else {
      isDataValid = false;
    }

    if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
            .contains(kCheque) ||
        paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
            .contains(kDD)) {
      String confirmAccountNumber = paymentEntity.confirmAccountNumber;
      String accountNumber = paymentEntity.accountNumber ?? "";
      if (confirmAccountNumber.isNotEmpty &&
          confirmAccountNumber.length > kMaxLength25) {
        isDataValid = false;
        CollectionPaymentFieldError collectionPaymentFieldError =
            CollectionPaymentFieldError(
                errorMessage: kConfirmAccountNumberCannotMoreThan25Digit,
                collectPaymentEnum: CollectPaymentEnum.confirmAccountNumber);
        listCollectionPaymentFieldError.add(collectionPaymentFieldError);
      }
      if (accountNumber.isNotEmpty && accountNumber.length > kMaxLength25) {
        isDataValid = false;
        CollectionPaymentFieldError collectionPaymentFieldError =
            CollectionPaymentFieldError(
                errorMessage: kAccountNumberCannotMoreThan25Digit,
                collectPaymentEnum: CollectPaymentEnum.accountNumber);
        listCollectionPaymentFieldError.add(collectionPaymentFieldError);
      }
      String accountHolderName = paymentEntity.accountHolderName ?? "";
      if (accountHolderName.isNotEmpty &&
          accountHolderName.length > kMaxLength255) {
        isDataValid = false;
        CollectionPaymentFieldError collectionPaymentFieldError =
            CollectionPaymentFieldError(
                errorMessage: "",
                collectPaymentEnum: CollectPaymentEnum.accountHolderName);
        listCollectionPaymentFieldError.add(collectionPaymentFieldError);
      }

      if (paymentEntity.accountNumber != paymentEntity.confirmAccountNumber &&
          paymentEntity.confirmAccountNumber.isNotEmpty) {
        isDataValid = false;
        CollectionPaymentFieldError collectionPaymentFieldError =
            CollectionPaymentFieldError(
                errorMessage: kAccountNumberDoesNotMatched,
                collectPaymentEnum: CollectPaymentEnum.confirmAccountNumber);
        listCollectionPaymentFieldError.add(collectionPaymentFieldError);
      }

      if ((paymentEntity.accountHolderName?.isEmpty ?? true) ||
          !CommonUtils.isAlphaNumeric(paymentEntity.accountHolderName ?? "")) {
        isDataValid = false;
      }
      if (paymentEntity.accountNumber?.isEmpty ?? true) {
        isDataValid = false;
      }
      if (paymentEntity.confirmAccountNumber.isEmpty) {
        isDataValid = false;
      }
      if (paymentEntity.calenderDate?.isEmpty ?? true) {
        isDataValid = false;
      }
      if (paymentEntity.ifsc?.isEmpty ?? true) {
        isDataValid = false;
      }
      if (paymentEntity.bankName?.isEmpty ?? true) {
        isDataValid = false;
      }

      if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
          .contains(kCheque)) {
        if ((paymentEntity.chequeNumber?.isEmpty ?? true) ||
            !CommonUtils.isAlphaNumeric(paymentEntity.chequeNumber ?? "")) {
          isDataValid = false;
        }

        if (!isChequeNumberValid(
            chequeNumber: paymentEntity.chequeNumber ?? "")) {
          isDataValid = false;
          CollectionPaymentFieldError collectionPaymentFieldError =
              CollectionPaymentFieldError(
                  errorMessage: (paymentEntity.recordPtpEntity
                              .allocatedAccountEntity?.accountType ==
                          kAutofin)
                      ? kAutoFinInvalidChequeNumberText
                      : kFinoneInvalidChequeNumberText,
                  collectPaymentEnum: CollectPaymentEnum.chequeNumber);
          listCollectionPaymentFieldError.add(collectionPaymentFieldError);
        }
      } else if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
          .contains(kDD)) {
        if ((paymentEntity.ddNumber?.isEmpty ?? true) ||
            !CommonUtils.isAlphaNumeric(paymentEntity.ddNumber ?? "")) {
          isDataValid = false;
        }

        if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name
                .contains(kDD) &&
            paymentEntity.ddNumber.toString().length < 6) {
          isDataValid = false;
          CollectionPaymentFieldError collectionPaymentFieldError =
              CollectionPaymentFieldError(
                  errorMessage: "DD number must be six digits",
                  collectPaymentEnum: CollectPaymentEnum.ddChequeNumber);
          listCollectionPaymentFieldError.add(collectionPaymentFieldError);
        }
      }

      if (paymentEntity.ifsc != null &&
          paymentEntity.ifsc!.length < 11 &&
          !CommonUtils.isAlphaNumeric(paymentEntity.ifsc ?? "")) {
        isValidIfsc = false;
        paymentEntity.bankName = "";
        paymentEntity.branchName = "";
      }

      if (paymentEntity.ifsc?.isNotEmpty == true && !isValidIfsc) {
        isDataValid = false;
        if (paymentEntity.ifsc?.length == 11) {
          CollectionPaymentFieldError collectionPaymentFieldError =
              CollectionPaymentFieldError(
                  errorMessage: kIfscCodeNotValid,
                  collectPaymentEnum: CollectPaymentEnum.ifsc);
          listCollectionPaymentFieldError.add(collectionPaymentFieldError);
        }
      }
    }

    emit(state.copyWith(
        key: UniqueKey(),
        paymentEntity: paymentEntity,
        listCollectionPaymentFieldError: listCollectionPaymentFieldError,
        isSubmitEnable: isDataValid));
  }

  double getTransactionTypeAmount({required String transactionType}) {
    return CommonUtils.getAmount(
        transactionType: transactionType,
        recordPtpEntity: paymentEntity.recordPtpEntity);
  }

  bool isTransactionTypeAmountExceed(
      {required String transactionType, required double amount}) {
    return amount > getTransactionTypeAmount(transactionType: transactionType);
  }

  bool isTravelDebtAmountValid({required double amount}) {
    if (amount > MasterConfig.dataConfig.kTravelDebtExceedLimit) {
      return false;
    }
    return true;
  }

  bool isTravelDebit200AmountValid({required double amount}) {
    if (amount > MasterConfig.dataConfig.kTravelDebitExceed200Limit) {
      return false;
    }
    return true;
  }

  bool isTransactionAmountZero({required String transactionType}) {
    return (getTransactionTypeAmount(transactionType: transactionType))
            .toInt() ==
        0;
  }

  String getCustomTransactionTypeName({required String transactionType}) {
    if (transactionType == kAIC) {
      return kPenalCharges;
    }
    return transactionType;
  }

  TransactionErrorData isExcessDueAmountValid(
      {required String transactionType, required double amount}) {
    if (isTransactionAmountZero(transactionType: transactionType)) {
      return TransactionErrorData(
          transactionErrorMessage: kDueAmountZero, isValid: false);
    }
    bool isTransactionAmountExceed = isTransactionTypeAmountExceed(
        amount: amount, transactionType: transactionType);
    return TransactionErrorData(
        transactionErrorMessage: isTransactionAmountExceed
            ? kExcessDueErrorMessage(
                transactionType: getCustomTransactionTypeName(
                    transactionType: transactionType),
                amount:
                    (getTransactionTypeAmount(transactionType: transactionType)
                        .toInt()))
            : "",
        isValid: isTransactionAmountExceed == true ? false : true);
  }

  TransactionErrorData validateTransactionTypeAmount(
      {required String transactionType, required double amount}) {
    if (transactionType == kTravelDebt) {
      if (paymentEntity.recordPtpEntity.allocatedAccountEntity?.accountType ==
          kFinnone) {
        return TransactionErrorData(
            transactionErrorMessage: isTravelDebit200AmountValid(amount: amount)
                ? ""
                : kTravelDebitErrorMessage(),
            isValid: isTravelDebit200AmountValid(amount: amount));
      }
      return TransactionErrorData(
          transactionErrorMessage: isTravelDebtAmountValid(amount: amount)
              ? ""
              : kTravelDebtErrorMessage(),
          isValid: isTravelDebtAmountValid(amount: amount));
    }

    if ((CommonUtils.getNonDueTransactionType().contains(transactionType))) {
      return isExcessDueAmountValid(
          transactionType: transactionType, amount: amount);
    }

    return TransactionErrorData(transactionErrorMessage: "", isValid: true);
  }

  bool isChequeNumberValidForAutoFin({required String chequeNumber}) {
    return chequeNumber.length <= kMaxAutoFinChequeNumberLength;
  }

  bool isChequeNumberValidForFinone({required String chequeNumber}) {
    return chequeNumber.length == kMaxFinoneChequeNumberLength;
  }

  bool isChequeNumberValid({required String chequeNumber}) {
    if (paymentEntity.recordPtpEntity.allocatedAccountEntity?.accountType ==
        kAutofin) {
      return isChequeNumberValidForAutoFin(chequeNumber: chequeNumber);
    } else if (paymentEntity
            .recordPtpEntity.allocatedAccountEntity?.accountType ==
        kFinnone) {
      return isChequeNumberValidForFinone(chequeNumber: chequeNumber);
    }
    return false;
  }

  FutureOr<void> _onContactToADD(
      AddNewContactEvent event, Emitter<CollectPaymentDataState> emit) async {
    await _getNetworkStatus();
    var isContactAdd = false;
    final contactNumberList =
        paymentEntity.recordPtpEntity.allocatedAccountEntity?.contactNumberList;
    var isOffline = paymentEntity.recordPtpEntity.isOffline ?? false;
    if (contactNumberList?.isNotEmpty == true &&
        contactNumberList!.length < kContactsCount &&
        isOffline == false) {
      isContactAdd = true;
    }
  }

  FutureOr<void> _getNetworkStatus() async {
    await CommonUtils.getNetworkStatus().then((value) {
      paymentEntity.recordPtpEntity.isOffline = !value;
    });
  }

  FutureOr<void> _selectSourceOfFund(
      SourceOfFund event, Emitter<CollectPaymentDataState> emit) {
    final sourceOfFundList = paymentEntity.sourceOfFund ?? [];

    final selectedSourceOfFund = sourceOfFundList.firstWhere(
      (item) => item.value == event.selectedSourceOfFund,
      orElse: () => sourceOfFundList.isNotEmpty
          ? sourceOfFundList.first
          : NestedConfigDropdown(value: ""),
    );
    emit(state.copyWith(
        sourceOfFundEntity: SourceOfFundEntity(
            code: selectedSourceOfFund.code,
            value: selectedSourceOfFund.value)));

    paymentEntity.sourceOfFundEntity = state.sourceOfFundEntity;
  }
}
