import "dart:async";
import "package:bloc/bloc.dart";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/create_pay_in_slip_api.dart";
import "../../data/datasource/remote/unbatched_deposition_api.dart";
import "../../data/model/create_pay_in_slip_request_model.dart";
import "../../data/repository_imp/create_pay_in_slip_repository_impl.dart";
import "../../data/repository_imp/deposition_repository_impl.dart";
import "../../domain/entities/create_pay_in_slip_entity.dart";
import "../../domain/entities/unbatched_payment_entity.dart";
import "../../domain/repositories/create_pay_in_slip_repository.dart";
import "../../domain/repositories/deposition_list_repository.dart";

part "deposition_event.dart";
part "deposition_state.dart";

class DepositionBloc extends Bloc<DepositionEvent, DepositionDataState> {
  UnBatchedPaymentEntity? depositionUnBatchedPaymentEntity;
  CreatePayInSlipEntity? createPayInSlipEntity;
  late DepositionUnBatchedPaymentRepository
      depositionUnBatchedPaymentRepository;
  late CreatePayInSlipRepository createPayInSlipRepository;
  late SystemStatusManager systemStatusManager;

  DepositionBloc(
      [DepositionUnBatchedPaymentRepository? depositionUnBatchedPaymentRepo,
      CreatePayInSlipRepository? createPayInSlipRepo,
      SystemStatusManager? systemStatusManagerImp])
      : super(DepositionDataState(key: UniqueKey())) {
    depositionUnBatchedPaymentRepository = depositionUnBatchedPaymentRepo ??
        DepositionRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          unBatchedDepositionApi:
              UnBatchedDepositionApi(CollectionNetworkClient().dio),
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

    on<GetDepositionUnBatchedPaymentsEvent>(
        _getDepositionUnBatchedPaymentsEvent);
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
          depositionState:DepositionStatus.permissionCheck,
          restriction: deniedRestrictions,
          key: UniqueKey()));
    } else {
     await confirmDepositionUnBatchedPaymentsEvent(event.createPayInSlipRequestModel, emit);
    }
  }

  Future<FutureOr<void>> _getDepositionUnBatchedPaymentsEvent(
      GetDepositionUnBatchedPaymentsEvent event,
      Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(depositionState: DepositionStatus.initial));
    final Result<UnBatchedPaymentEntity> result =
        await depositionUnBatchedPaymentRepository.fetchUnBatchedPayments();
    if (result is Success<UnBatchedPaymentEntity>) {
      depositionUnBatchedPaymentEntity = result.data;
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

  void _handleDepositionSuccess(Emitter<DepositionDataState> emit,
      UnBatchedPaymentEntity depositionUnBatchedPaymentEntity) {
    UnBatchedPaymentEntity entity = depositionUnBatchedPaymentEntity;
    emit(state.copyWith(
        depositionState: DepositionStatus.unBatchedSuccess,
        unBatchedPaymentEntity: entity));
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

  FutureOr<void> confirmDepositionUnBatchedPaymentsEvent(
      CreatePayInSlipRequestModel createPayInSlipRequestModel,
      Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(
      depositionState: DepositionStatus.initial,
    ));
    final Result<CreatePayInSlipEntity> result = await createPayInSlipRepository
        .createPayInSlip(createPayInSlipRequestModel);
    if (result is Success<CreatePayInSlipEntity>) {
      createPayInSlipEntity = result.data;
      emit(state.copyWith(
          depositionState: DepositionStatus.createPayInSlipSuccess,
          createPayInSlipEntity: createPayInSlipEntity));
    } else if (result is Fail) {
      _handleDepositionFailure(emit, result as Fail);
    }
  }

/*  FutureOr<void> confirmDepositionUnBatchedPaymentsEvent(
      ConfirmDepositionUnBatchedPaymentsEvent event,
      Emitter<DepositionDataState> emit) async {
    emit(state.copyWith(
      depositionState: DepositionStatus.initial,
    ));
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
  }*/
}
