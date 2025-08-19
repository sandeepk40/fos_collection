import "dart:async";
import "package:bloc/bloc.dart";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/functions_utils.dart";
import "../../../../../network/network_service.dart";
import "../../../../accounts/account_details/data/repository_imp/receipt_pdf_repository_impl.dart";
import "../../../../accounts/account_details/domain/entities/receipt_pdf_entity.dart";
import "../../../../accounts/account_details/domain/repositories/receipt_pdf_repository.dart";
import "../../../../common/services/data/respository_impl/battery_manager_impl.dart";
import "../../../../common/services/domain/repository/battery_manager.dart";
import "../../../../common/user_location/data/local/user_location_db_data_source.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_ack_pis_entity.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../pis_details/data/model/pis_details_request_model.dart";
import "../../../pis_details/data/repository_imp/pis_details_repository_impl.dart";
import "../../../pis_details/domain/entities/pis_details_entity.dart";
import "../../../pis_details/domain/repositories/pis_details_repository.dart";
import "../../../rectify_pis/short_excess_amount/domain/enitities/rectify_pis_entity.dart";
import "../../data/datasource/remote/create_pay_in_slip_api.dart";
import "../../data/datasource/remote/payment_deposition_api.dart";
import "../../data/model/create_pay_in_slip_request_model.dart";
import "../../data/repository_imp/create_pay_in_slip_repository_impl.dart";
import "../../data/repository_imp/deposition_repository_impl.dart";
import "../../domain/entities/create_pay_in_slip_entity.dart";
import "../../domain/entities/deposition_entity.dart";
import "../../domain/entities/unbatched_payment_entity.dart";
import "../../domain/repositories/create_pay_in_slip_repository.dart";
import "../../domain/repositories/deposition_list_repository.dart";

part "deposition_event.dart";

part "deposition_state.dart";

class DepositionBloc extends Bloc<DepositionEvent, DepositionDataState> {
  UnBatchedPaymentEntity? depositionUnBatchedPaymentEntity;
  CreatePayInSlipEntity? createPayInSlipEntity;
  int stateCounter = 0;

  late DepositionPaymentRepository depositionUnBatchedPaymentRepository;
  late CreatePayInSlipRepository createPayInSlipRepository;
  late SystemStatusManager systemStatusManager;
  late UserLocationDbDataSourceImpl userLocationDbDataSourceImpl;
  final BatteryManager _batteryManager;
  late ReceiptPDFRepository receiptPDFRepository;
  late PISDetailsRepository pisDetailsRepository;

  DepositionBloc({
    DepositionPaymentRepository? depositionUnBatchedPaymentRepo,
    CreatePayInSlipRepository? createPayInSlipRepo,
    UserLocationDbDataSourceImpl? userLocationDbDataSourceImpl,
    SystemStatusManager? systemStatusManagerImp,
    BatteryManager? batteryManager,
    ReceiptPDFRepository? receiptPDFRepo,
    PISDetailsRepository? pisDetailsRepo,
  })  : _batteryManager = batteryManager ?? BatteryManagerImpl(),
        super(DepositionDataState(key: UniqueKey())) {
    depositionUnBatchedPaymentRepository = depositionUnBatchedPaymentRepo ??
        DepositionRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          depositionPaymentApi: DepositionPaymentApi(
            CollectionNetworkClient().dio,
          ),
        );
    createPayInSlipRepository = createPayInSlipRepo ??
        CreatePayInSlipRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          createPayInSlipApi: CreatePayInSlipApi(CollectionNetworkClient().dio),
        );
    systemStatusManager = systemStatusManagerImp ??
        SystemStatusManagerImpl(
            completeRequestList: [
              RestrictionType.autoTimeZone,
              RestrictionType.gps
            ],
            mandatoryRequestList: [
              RestrictionType.autoTimeZone,
              RestrictionType.gps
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
    receiptPDFRepository = receiptPDFRepo ??
        ReceiptPDFRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    pisDetailsRepository = pisDetailsRepo ??
        PISDetailsRepositoryImpl(networkInfo: NetworkConnectivityInfo());

    on<GetDepositionUnBatchedPaymentsEvent>(
        _getDepositionUnBatchedPaymentsEvent);
    on<DepositionResetDataEvent>(_depositionResetDataEvent);
    on<GetBatteryLevelDepositionEvent>(_getGetBatteryLevel);
    on<OnTapDepositionChipFilterTypeEvent>(_onTapDepositionChipFilterTypeEvent);
    on<ConfirmDepositionUnBatchedPaymentsEvent>(_onCheckAllDeniedRestriction);
    on<FromRectifyClickEvent>(_fromRectifyClickEvent);
    on<SelectManuallyReceiptsEvent>(_selectManuallyReceiptsEvent);
    on<OnViewDepositionReceiptPDFClickEvent>(_onViewReceiptPDFClick);
    on<DepositionResetStateEvent>(_resetStateStatusEvent);
    on<OnGoToSubmitPISEvent>(_goToSubmitPisEvent);
  }

  FutureOr<void> _resetStateStatusEvent(DepositionResetStateEvent event,
      Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(
      depositionState: DepositionStatus.unBatchedSuccess,
    ));
  }

  FutureOr<void> _onCheckAllDeniedRestriction(
      ConfirmDepositionUnBatchedPaymentsEvent event,
      Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(
        depositionState: DepositionStatus.initial, isButtonEnable: false));
    await systemStatusManager.requestAllRestrictions();
    final deniedRestrictions =
        systemStatusManager.permanentlyDeniedMandatoryRestrictions();
    if (deniedRestrictions.isNotEmpty) {
      emit(state.copyWith(
          depositionState: DepositionStatus.permissionCheck,
          restriction: deniedRestrictions,
          isButtonEnable: true,
          key: UniqueKey()));
    } else {
      await _confirmDepositionUnBatchedPaymentsEvent(event, emit);
    }
  }

  Future<DepositionListener?> get _getBatteryStatusAlert async {
    BatteryLevelStatus batteryLevelStatus =
        await _batteryManager.getBatteryStatus;
    if (batteryLevelStatus == BatteryLevelStatus.warning) {
      return DepositionListener.lowBatteryLevelWarning;
    } else if (batteryLevelStatus == BatteryLevelStatus.danger) {
      return DepositionListener.lowBatteryLevelDanger;
    }
    return null;
  }

  FutureOr<void> _getGetBatteryLevel(GetBatteryLevelDepositionEvent event,
      Emitter<DepositionDataState> emit) async {
    DepositionListener? depositionListener = await _getBatteryStatusAlert;
    emit(state.copyWith(
      key: UniqueKey(),
      depositionListener: depositionListener,
    ));
  }

  Future<FutureOr<void>> _getDepositionUnBatchedPaymentsEvent(
      GetDepositionUnBatchedPaymentsEvent event,
      Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(depositionState: DepositionStatus.initial));
    final Result<DepositionEntity> result =
        await depositionUnBatchedPaymentRepository.fetchDepositionPayment();
    if (result is Success<DepositionEntity>) {
      result.data.unBatchedPaymentEntity?.selectedFilterType =
          event.depositionChipFilterType != null
              ? event.depositionChipFilterType
              : (depositionUnBatchedPaymentEntity?.selectedFilterType ??
                  DepositionChipFilterType.cash);
      depositionUnBatchedPaymentEntity = result.data.unBatchedPaymentEntity;
      result.data.navigateTo = event.navigateTo != null
          ? event.navigateTo
          : DepositionNavigatePage.rejectedPisPage;

      _handleDepositionSuccess(emit, result.data);
    } else if (result is Fail) {
      _handleDepositionFailure(emit, result as Fail);
    }
  }

  void _handleDepositionFailure(
      Emitter<DepositionDataState> emit, Fail failure) {
    emit(state.copyWith(
        isButtonEnable: true,
        depositionState: DepositionStatus.failure,
        errorMessage: failure.errorMessage ?? ""));
  }

  void _handleDepositionSuccess(
    Emitter<DepositionDataState> emit,
    DepositionEntity? depositionEntity,
  ) {
    emit(state.copyWith(
        depositionState: DepositionStatus.unBatchedSuccess,
        isButtonEnable: true,
        unBatchedPaymentEntity: depositionUnBatchedPaymentEntity,
        rejectedPisDetailsEntity: depositionEntity?.rejectedPisDetailsEntity,
        navigateTo: depositionEntity?.navigateTo));
  }

  FutureOr<void> _onTapDepositionChipFilterTypeEvent(
      OnTapDepositionChipFilterTypeEvent event,
      Emitter<DepositionDataState> emit) {
    emit(state.copyWith(
      depositionState: DepositionStatus.initial,
    ));
    depositionUnBatchedPaymentEntity?.selectedFilterType =
        event.depositionChipFilterType;
    emit(state.copyWith(
        depositionState: DepositionStatus.unBatchedSuccess,
        unBatchedPaymentEntity: depositionUnBatchedPaymentEntity));
  }

  FutureOr<void> _confirmDepositionUnBatchedPaymentsEvent(
      ConfirmDepositionUnBatchedPaymentsEvent event,
      Emitter<DepositionDataState> emit) async {
    final position = await CommonUtils.getCurrentPosition();
    if (position != null) {
        userLocationDbDataSourceImpl.storeUserLocationData(
            latitude: position.latitude,
            longitude: position.longitude,
            currentDate: DateTime.now());
      }
    final Result<CreatePayInSlipEntity> result = await createPayInSlipRepository
        .createPayInSlip(event.createPayInSlipRequestModel);
    if (result is Success<CreatePayInSlipEntity>) {
      createPayInSlipEntity = result.data;
      emit(state.copyWith(
          isButtonEnable: true,
          depositionState: DepositionStatus.createPayInSlipSuccess,
          createPayInSlipEntity: createPayInSlipEntity));
    } else if (result is Fail) {
      _handleDepositionFailure(emit, result as Fail);
    }
  }

  FutureOr<void> _fromRectifyClickEvent(
      FromRectifyClickEvent event, Emitter<DepositionDataState> emit) {
    RectifyPisEntity? rectifyPisEntity = event.rectifyPisEntity;
    emit(state.copyWith(
        depositionState: DepositionStatus.initial,
        rejectedPisDetailsEntity: event.pisDetailsEntity));
    int totalRejectedReceipts = 0;
    for (PISDetailsEntity item
        in rectifyPisEntity?.pisDetailsEntityList ?? []) {
      totalRejectedReceipts =
          totalRejectedReceipts + (item.receiptDataEntity?.length ?? 0);
    }
    rectifyPisEntity?.totalCashReceiptsToRectify =
        (rectifyPisEntity.currentPisReceiptsEntity.length) +
            (rectifyPisEntity
                    .unBatchedPaymentEntity?.cashListDetails?.totalReceipts ??
                0) +
            totalRejectedReceipts; // total cash receipts to rectify
    //by default initially current receipt should be selected
    for (ReceiptDataEntity element
        in rectifyPisEntity?.currentPisReceiptsEntity ?? []) {
      element.isSelected = true;
    }
    List<ReceiptDataEntity> currentSelectedReceipts = rectifyPisEntity
            ?.currentPisReceiptsEntity
            .where((element) => element.isSelected)
            .toList() ??
        [];

    emit(state.copyWith(
        depositionState: DepositionStatus.rectifyPisSuccess,
        rectifyPisEntity: rectifyPisEntity,
        bankBranchDepositionEntity:
            _getBankBranchDepositionEntity(rectifyPisEntity: rectifyPisEntity),
        navigateTo: DepositionNavigatePage.rectifiedDepositionScreen,
        selectedReceiptsToRectify: currentSelectedReceipts,
        isRectify: true));
  }

  BankBranchDepositionEntity _getBankBranchDepositionEntity(
      {required RectifyPisEntity? rectifyPisEntity}) {
    final cashListDetails =
        rectifyPisEntity?.unBatchedPaymentEntity?.cashListDetails;
    final totalAmount = cashListDetails?.totalAmount ?? 0;
    final totalReceipts = cashListDetails?.paymentTypeList?.length ?? 0;
    final rejectedPIS = rectifyPisEntity?.pisDetailsEntityList;
    List<AckPisEntity> listAckPisEntity = [];
    rejectedPIS?.forEach((e) {
      listAckPisEntity.addAll(e.listAckPisEntity ?? []);
    });

    PISDetailsEntity? oldPisDetails = _getOldestPis(rejectedPIS ?? []);

    final bankBranchDepositionEntity = BankBranchDepositionEntity(
      payInSlipAmount: totalAmount,
      totalNoOfReceipts: totalReceipts,
      payInSlipNo: oldPisDetails?.payInSlipNo ?? "",
      paymentMode: oldPisDetails?.paymentMode?.toUpperCase() ??
          DepositionChipFilterType.cash.name.toUpperCase(),
      listAckPisEntity: listAckPisEntity,
      receiptDetails: rectifyPisEntity
          ?.unBatchedPaymentEntity?.cashListDetails?.paymentTypeList,
      placeOfDepositType: PlaceOfDepositType.bank,
      isRectify: true,
      reason: oldPisDetails?.reason,
      reasonType: oldPisDetails?.reasonType,
      cancelPisNumbers:
          rejectedPIS?.map((e) => e.payInSlipNo ?? "").toList() ?? [],
    );
    return bankBranchDepositionEntity;
  }

  PISDetailsEntity? _getOldestPis(List<PISDetailsEntity> rejectedPIS) {
    if (rejectedPIS.isNotEmpty) {
      return rejectedPIS.reduce((current, next) {
        final currentOldDate =
            tryFunction(() => DateTime.parse(current.pisCreationDate ?? ""));
        final nextDate =
            tryFunction(() => DateTime.parse(next.pisCreationDate ?? ""));
        if (currentOldDate != null && nextDate != null) {
          return nextDate.isBefore(currentOldDate) ? next : current;
        }
        return current;
      });
    }
    return null;
  }

  FutureOr<void> _selectManuallyReceiptsEvent(
      SelectManuallyReceiptsEvent event, Emitter<DepositionDataState> emit) {
    List<ReceiptDataEntity> selectedReceipts = [];
    List<ReceiptDataEntity> toBeAdjustedReceipts = [];
    switch (event.rectifyReceiptType) {
      case RectifyReceiptType.currentReceipt:
        state.rectifyPisEntity?.currentPisReceiptsEntity[event.index]
            .isSelected = event.selectedValue ?? false;
        break;
      case RectifyReceiptType.rejectedReceipt:
        if (event.rejectedReceiptIndex != null) {
          state
              .rectifyPisEntity
              ?.pisDetailsEntityList?[event.rejectedReceiptIndex!]
              .receiptDataEntity?[event.index]
              .isSelected = event.selectedValue ?? false;
        }

        break;
      case RectifyReceiptType.unBatchedReceipt:
        state
            .rectifyPisEntity
            ?.unBatchedPaymentEntity
            ?.cashListDetails
            ?.paymentTypeList?[event.index]
            .isSelected = event.selectedValue ?? false;
        break;
    }

    List<ReceiptDataEntity> selectedCurrentReceipts = state
            .rectifyPisEntity?.currentPisReceiptsEntity
            .where((element) => element.isSelected)
            .toList() ??
        [];
    List<ReceiptDataEntity> unSelectedCurrentReceipts = state
            .rectifyPisEntity?.currentPisReceiptsEntity
            .where((element) => !element.isSelected)
            .toList() ??
        [];
    List<ReceiptDataEntity> selectedRejectedReceipts = [];
    for (PISDetailsEntity item
        in state.rectifyPisEntity?.pisDetailsEntityList ?? []) {
      var receipts = item.receiptDataEntity
              ?.where((element) => element.isSelected)
              .toList() ??
          [];
      selectedRejectedReceipts.addAll(receipts);
    }

    List<ReceiptDataEntity> selectedUnBatchedReceipts = state.rectifyPisEntity
            ?.unBatchedPaymentEntity?.cashListDetails?.paymentTypeList
            ?.where((element) => element.isSelected)
            .toList() ??
        [];
    selectedReceipts.addAll(selectedCurrentReceipts +
        selectedRejectedReceipts +
        selectedUnBatchedReceipts);

    toBeAdjustedReceipts.addAll(unSelectedCurrentReceipts +
        selectedRejectedReceipts +
        selectedUnBatchedReceipts);
    emit(state.copyWith(
        key: ValueKey(_uniqueStateCounter()),
        depositionState: DepositionStatus.rectifyPisSuccess,
        selectedReceiptsToRectify: selectedReceipts,
        toBeAdjustedReceipts: toBeAdjustedReceipts));
  }

  int _uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }

  FutureOr<void> _depositionResetDataEvent(
      DepositionResetDataEvent event, Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(
        key: ValueKey(_uniqueStateCounter()),
        rejectedPisDetailsEntity: PISDetailsEntity()));
  }

  FutureOr<void> _onViewReceiptPDFClick(
      OnViewDepositionReceiptPDFClickEvent event,
      Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(depositionState: DepositionStatus.initial));
    final Result<ReceiptPDFEntity> result = await receiptPDFRepository
        .getReceiptPDF(receiptNo: event.receiptDataEntity?.receiptNo ?? "");

    if (result is Success<ReceiptPDFEntity>) {
      emit(state.copyWith(
        depositionState: DepositionStatus.viewReceiptPDFSuccess,
        docType: FileType.pdf,
        receiptPDFData: result.data.convertStatCardToBase64(),
        fileName: "Receipt - ${event.receiptDataEntity?.receiptNo}",
      ));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          depositionState: DepositionStatus.failure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> _goToSubmitPisEvent(
      OnGoToSubmitPISEvent event, Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(
        depositionState: DepositionStatus.initial, isButtonEnable: false));
    final Result<PISDetailsEntity> result = await pisDetailsRepository
        .fetchPISDetails(pisDetailsRequestModel: event.pisDetailsRequestModel);
    if (result is Success<PISDetailsEntity>) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          depositionState: DepositionStatus.getPisDetailsSuccess,
          createdPisDetailsEntity: result.data));
    } else if (result is Fail) {
      _handleDepositionFailure(emit, result as Fail);
    }
  }
}
