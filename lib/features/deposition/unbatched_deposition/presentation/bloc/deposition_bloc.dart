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
import "../../../../../network/network_service.dart";
import "../../../../common/services/data/respository_impl/battery_manager_impl.dart";
import "../../../../common/services/domain/repository/battery_manager.dart";
import "../../../../common/user_location/data/local/user_location_db_data_source.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../pis_details/domain/entities/pis_details_entity.dart";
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
  late DepositionPaymentRepository depositionUnBatchedPaymentRepository;
  late CreatePayInSlipRepository createPayInSlipRepository;
  late SystemStatusManager systemStatusManager;
  late UserLocationDbDataSourceImpl userLocationDbDataSourceImpl;
  final BatteryManager _batteryManager;

  DepositionBloc({
    DepositionPaymentRepository? depositionUnBatchedPaymentRepo,
    CreatePayInSlipRepository? createPayInSlipRepo,
    UserLocationDbDataSourceImpl? userLocationDbDataSourceImpl,
    SystemStatusManager? systemStatusManagerImp,
    BatteryManager? batteryManager,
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
            completeRequestList: [RestrictionType.autoTimeZone],
            mandatoryRequestList: [RestrictionType.autoTimeZone],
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

    on<GetDepositionUnBatchedPaymentsEvent>(
        _getDepositionUnBatchedPaymentsEvent);
    on<GetBatteryLevelDepositionEvent>(_getGetBatteryLevel);
    on<OnTapDepositionChipFilterTypeEvent>(_onTapDepositionChipFilterTypeEvent);
    on<ConfirmDepositionUnBatchedPaymentsEvent>(_onCheckAllDeniedRestriction);
  }

  FutureOr<void> _onCheckAllDeniedRestriction(
      ConfirmDepositionUnBatchedPaymentsEvent event,
      Emitter<DepositionDataState> emit) async {
    await systemStatusManager.requestAllRestrictions();
    final deniedRestrictions =
        systemStatusManager.permanentlyDeniedMandatoryRestrictions();
    if (deniedRestrictions.isNotEmpty) {
      emit(state.copyWith(
          depositionState: DepositionStatus.permissionCheck,
          restriction: deniedRestrictions,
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
        depositionState: DepositionStatus.failure,
        errorMessage: failure.errorMessage ?? ""));
  }

  void _handleDepositionSuccess(
    Emitter<DepositionDataState> emit,
    DepositionEntity? depositionEntity,
  ) {
    emit(state.copyWith(
        depositionState: DepositionStatus.unBatchedSuccess,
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
    emit(state.copyWith(
      depositionState: DepositionStatus.initial,
    ));
    CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        userLocationDbDataSourceImpl.storeUserLocationData(
            latitude: position.latitude,
            longitude: position.longitude,
            currentDate: DateTime.now());
      }
    });
    final Result<CreatePayInSlipEntity> result = await createPayInSlipRepository
        .createPayInSlip(event.createPayInSlipRequestModel);
    if (result is Success<CreatePayInSlipEntity>) {
      createPayInSlipEntity = result.data;
      emit(state.copyWith(
          depositionState: DepositionStatus.createPayInSlipSuccess,
          createPayInSlipEntity: createPayInSlipEntity));
    } else if (result is Fail) {
      _handleDepositionFailure(emit, result as Fail);
    }
  }
}
