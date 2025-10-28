import "dart:async";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../payment/presentation/bloc/collect_payment_bloc.dart";
import "../../domain/entities/quick_pay_entity.dart";
import "record_ptp_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/record_ptp_api.dart";
import "../../data/model/record_ptp_response_model.dart";
import "../../data/repository_impl/record_ptp_repository_manager_impl.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/repositories/record_ptp_repository_manager.dart";
import "payment_link_event.dart";
import "payment_link_state.dart";

class PaymentLinkBloc extends Bloc<PaymentLinkEvent, PaymentLinkDataState> {
  RecordPtpEntity? ptpEntity;
  late RecordPtpRepositoryManager recordPtpMomRepository;
  late SystemStatusManager systemStatusManager;
  late AllocatedAccountsRepository allocatedAccountsRepository;

  PaymentLinkBloc({
    RecordPtpRepositoryManager? recordPtpMomRepository,
    AllocatedAccountsRepository? allocatedAccountsRepository,
    SystemStatusManager? systemStatusManager,
  }) : super(PaymentLinkDataState()) {
    this.recordPtpMomRepository = recordPtpMomRepository ??
        RecordPtpRepositoryManagerImpl(
            networkInfo: NetworkConnectivityInfo(),
            recordPtpMomApi: RecordPtpApi(CollectionNetworkClient().dio));
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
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
    on<InitialPaymentLinkEvent>(_initialSetup);
    on<PaymentLinkFieldChangeEvent>(_getFieldChange);
    on<PaymentLinkSubmitEvent>(_onCheckAllDeniedRestriction);
    on<PaymentLinkOverDueInfoTappedEvent>(_infoButtonClicked);
  }

  FutureOr<void> _onCheckAllDeniedRestriction(
      PaymentLinkSubmitEvent event, Emitter<PaymentLinkDataState> emit) async {
    await systemStatusManager.requestAllRestrictions();
    final deniedRestrictions =
        systemStatusManager.permanentlyDeniedMandatoryRestrictions();
    if (deniedRestrictions.isNotEmpty) {
      emit(state.copyWith(restriction: deniedRestrictions, key: UniqueKey()));
    } else {
      await _submitButtonClicked(event, emit);
    }
  }

  FutureOr<void> _initialSetup(
      InitialPaymentLinkEvent event, Emitter<PaymentLinkDataState> emit) async {
    ptpEntity = event.recordPtpEntity;
    ptpEntity?.quickPayData = null;
    emit(state.copyWith(
        key: UniqueKey(),
        isAddNumber: await _isAddContactNumber(),
        isSubmitEnable: validateContact() && validateFields(),
        ptpEntity: ptpEntity));
  }

  FutureOr<void> _getFieldChange(PaymentLinkFieldChangeEvent event,
      Emitter<PaymentLinkDataState> emit) async {
    ptpEntity?.quickPayData ??= QuickPayData(
      hpaNo: ptpEntity?.allocatedAccountEntity?.loanAccountNumber ?? "",
      phoneNumber: ptpEntity?.primaryContactNo ?? "",
      penalCharges: 0.0,
      crcAmount: 0.0,
      emiAmount: 0.0,
    );
    ptpEntity?.selectedPhoneIndex = event.selectedContactNumberIndex;

    _getContactNumberText();
    if (ptpEntity
            ?.allocatedAccountEntity
            ?.contactNumberList?[ptpEntity?.selectedPhoneIndex ?? 0]
            .phoneNumber !=
        null) {
      ptpEntity?.quickPayData?.phoneNumber =
          CommonUtils.getPrimaryContactNumber(state
                  .recordPtpEntity?.allocatedAccountEntity?.contactNumberList ??
              []);
    }
    if (ptpEntity?.allocatedAccountEntity?.loanAccountNumber != null) {
      ptpEntity?.quickPayData?.hpaNo =
          ptpEntity!.allocatedAccountEntity!.loanAccountNumber;
    }
    if (event.afcAmount != null) {
      ptpEntity?.quickPayData?.penalCharges = event.afcAmount ?? 0;
    }
    if (event.craAmount != null) {
      ptpEntity?.quickPayData?.crcAmount = event.craAmount ?? 0;
    }
    if (event.installmentAmount != null) {
      ptpEntity?.quickPayData?.emiAmount = event.installmentAmount ?? 0;
    }
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: validateContact() && validateFields(),
        isAddNumber: await _isAddContactNumber(),
        ptpEntity: ptpEntity));
  }

  FutureOr<void> _infoButtonClicked(PaymentLinkOverDueInfoTappedEvent event,
      Emitter<PaymentLinkDataState> emit) async {
    emit(state.copyWith(
        key: UniqueKey(),
        showInfoView: !(state.showInfoView ?? false),
        ptpEntity: ptpEntity));
  }

  FutureOr<void> _submitButtonClicked(
      PaymentLinkSubmitEvent event, Emitter<PaymentLinkDataState> emit) async {
    emit(state.copyWith(showLoader: true));
    if (ptpEntity?.selectModeOfContact == kVisit &&
        (ptpEntity?.longitude == null || ptpEntity?.latitude == null)) {
      final position = await CommonUtils.getCurrentPosition();
      if (position != null) {
        ptpEntity?.latitude = position.latitude;
        ptpEntity?.longitude = position.longitude;
      }
    }
    final Result<RecordPtpResponseModel> result =
        await recordPtpMomRepository.recordPtpMom(recordPtpEntity: ptpEntity);
    if (result is Success<RecordPtpResponseModel>) {
      handleRecordPtpSuccess(emit, result);
      await updateInvalidContactStatusToDB();
    } else if (result is Fail) {
      handleRecordPtpMomFailure(emit, result as Fail);
    }
  }

  Future<void> updateInvalidContactStatusToDB() async {
    ContactNumberEntity? contactNumberList = ptpEntity?.selectedPhoneIndex != -1
        ? (ptpEntity?.allocatedAccountEntity
            ?.contactNumberList?[ptpEntity?.selectedPhoneIndex ?? 0])
        : null;
    if (contactNumberList != null) {
      if (contactNumberList.isInvalidContactNumber ?? false) {
        await allocatedAccountsRepository.updateAllocatedAccounts(
            hpaNumber:
                ptpEntity?.allocatedAccountEntity?.loanAccountNumber ?? "",
            contactNumberId: contactNumberList.id,
            invalidContactNumberStatus: false);
      }
    }
  }

  void handleRecordPtpMomFailure(
      Emitter<PaymentLinkDataState> emit, Fail result) {
    emit(state.copyWith(
      showLoader: false,
      recordPtpMomAlert: RecordPtpAlert(
          image: AppAsset.document_failed,
          title: kPtpFailure,
          description: result.errorMessage ?? ""),
    ));
  }

  void handleRecordPtpSuccess(Emitter<PaymentLinkDataState> emit,
      Success<RecordPtpResponseModel> result) {
    emit(state.copyWith(
      showLoader: false,
      recordPtpMomAlert: RecordPtpAlert(
          image: AppAsset.document_success,
          title: kPaymentLinkSuccessMsgTitle,
          description: ""),
    ));
  }

  void _getContactNumberText() {
    ptpEntity?.contactNumberText = ptpEntity?.selectedPhoneIndex != -1
        ? (ptpEntity
            ?.allocatedAccountEntity
            ?.contactNumberList?[ptpEntity?.selectedPhoneIndex ?? 0]
            .phoneNumber)
        : "";
  }

  bool validateContact() {
    return ptpEntity?.selectedPhoneIndex == -1 ? false : true;
  }

  Future<bool> _isAddContactNumber() async {
    await _getNetworkStatus();
    final contactNumberList =
        ptpEntity?.allocatedAccountEntity?.contactNumberList;
    var isOffline = ptpEntity?.isOffline ?? false;
    if (contactNumberList?.isNotEmpty == true &&
        contactNumberList!.length < kContactsCount &&
        isOffline == false) {
      return true;
    }
    return false;
  }

  bool validateFields() {
    final afcAmount = ptpEntity!.quickPayData!.penalCharges;
    final craAmount = ptpEntity!.quickPayData!.crcAmount;
    final installmentAmount = ptpEntity!.quickPayData!.emiAmount;
    final amountNotZero =
        afcAmount > 0 || craAmount > 0 || installmentAmount > 0;
    final afcAmountFilled = (ptpEntity?.quickPayData?.penalCharges != null &&
        ptpEntity!.quickPayData!.penalCharges <=
            (state.recordPtpEntity?.allocatedAccountEntity?.aic ?? 0));
    final craAmountFilled = (ptpEntity?.quickPayData?.crcAmount != null &&
        ptpEntity!.quickPayData!.crcAmount <=
            (state.recordPtpEntity?.allocatedAccountEntity
                    ?.chequeReturnCharges ??
                0));
    final installmentAmountFilled =
        (ptpEntity?.quickPayData?.emiAmount != null &&
            ptpEntity!.quickPayData!.emiAmount >= 0);

    return afcAmountFilled &&
        craAmountFilled &&
        installmentAmountFilled &&
        amountNotZero;
  }

  FutureOr<void> _getNetworkStatus() async {
    await CommonUtils.getNetworkStatus().then((value) {
      ptpEntity?.isOffline = !value;
    });
  }
}
