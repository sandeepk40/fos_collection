import "dart:async";

import 'package:bloc/bloc.dart';
import "package:dio/dio.dart";
import "package:equatable/equatable.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../data/datasource/remote/deposition_list_api.dart";
import "../../data/model/create_pay_in_slip_request_model.dart";
import "../../data/repository_imp/deposition_repository_impl.dart";
import "../../domain/entities/create_pay_in_slip_entity.dart";
import '../../domain/repositories/deposition_list_repository.dart';
import "../../domain/entities/deposition_unbatched_payment_entity.dart";

part 'deposition_event.dart';
part 'deposition_state.dart';

class DepositionBloc extends Bloc<DepositionEvent, DepositionState> {
  DepositionUnBatchedPaymentEntity? depositionUnBatchedPaymentEntity;
  CreatePayInSlipEntity? createPayInSlipEntity;
  late DepositionUnBatchedPaymentRepository
      depositionUnBatchedPaymentRepository;

  DepositionBloc(
      [DepositionUnBatchedPaymentRepository? depositionUnBatchedPaymentRepo])
      : super(DepositionInitialState()) {
    depositionUnBatchedPaymentRepository = depositionUnBatchedPaymentRepo ??
        DepositionRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          depositionListApi: DepositionListApi(CollectionNetworkClient().dio),
          // depositionListApi: DepositionListApi(
          //   Dio(
          //     BaseOptions(
          //       baseUrl: "http://10.53.200.17:3001/",
          //       responseType: ResponseType.json,
          //     ),
          //   ),
          // ),
        );
    on<GetDepositionUnBatchedPaymentsEvent>(
        _getDepositionUnBatchedPaymentsEvent);
    on<OnTapDepositionChipFilterTypeEvent>(_onTapDepositionChipFilterTypeEvent);
    on<ConfirmDepositionUnBatchedPaymentsEvent>(
        _confirmDepositionUnBatchedPaymentsEvent);
  }

  Future<FutureOr<void>> _getDepositionUnBatchedPaymentsEvent(
      GetDepositionUnBatchedPaymentsEvent event,
      Emitter<DepositionState> emit) async {
    emit(DepositionInitialState());
    final Result<DepositionUnBatchedPaymentEntity> result =
        await depositionUnBatchedPaymentRepository.fetchUnBatchedPayments();
    if (result is Success<DepositionUnBatchedPaymentEntity>) {
      depositionUnBatchedPaymentEntity = result.data;
      handleDepositionSuccess(emit, result.data);
    } else if (result is Fail) {
      handleDepositionFailure(emit, result as Fail);
    }
  }

  void handleDepositionFailure(Emitter<DepositionState> emit, Fail failure) {
    emit(DepositionFailedState(failure.errorMessage ?? ""));
  }

  void handleDepositionSuccess(Emitter<DepositionState> emit,
      DepositionUnBatchedPaymentEntity depositionUnBatchedPaymentEntity) {
    DepositionUnBatchedPaymentEntity entity = depositionUnBatchedPaymentEntity;

    emit(DepositionCompletedState(depositionUnBatchedPaymentEntity: entity));
  }

  FutureOr<void> _onTapDepositionChipFilterTypeEvent(
      OnTapDepositionChipFilterTypeEvent event, Emitter<DepositionState> emit) {
    emit(DepositionInitialState());
    depositionUnBatchedPaymentEntity?.selectedFilterType =
        event.depositionChipFilterType;
    emit(DepositionCompletedState(
        depositionUnBatchedPaymentEntity: depositionUnBatchedPaymentEntity));
  }

  FutureOr<void> _confirmDepositionUnBatchedPaymentsEvent(
      ConfirmDepositionUnBatchedPaymentsEvent event,
      Emitter<DepositionState> emit) async {
    emit(DepositionInitialState());
    final Result<CreatePayInSlipEntity> result =
        await depositionUnBatchedPaymentRepository
            .createPayInSlip(event.createPayInSlipRequestModel);
    if (result is Success<CreatePayInSlipEntity>) {
      createPayInSlipEntity = result.data;
      emit(CreatedPayInSlipCompletedSlipState(
          createPayInSlipEntity: createPayInSlipEntity));
    } else if (result is Fail) {
      handleDepositionFailure(emit, result as Fail);
    }
  }
}
