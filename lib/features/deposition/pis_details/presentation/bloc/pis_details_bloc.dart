import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../network/network_service.dart";
import "../../../rectify_pis/short_excess_amount/data/datasource/remote/rectify_pis_api.dart";
import "../../../rectify_pis/short_excess_amount/data/model/rectify_pis_request_model.dart";
import "../../../rectify_pis/short_excess_amount/data/repository_imp/rectify_pis_repository_impl.dart";
import "../../../rectify_pis/short_excess_amount/domain/enitities/rectify_pis_entity.dart";
import "../../../rectify_pis/short_excess_amount/domain/repositories/rectify_pis_repository.dart";
import "../../data/datasource/remote/pis_details_api.dart";
import "../../data/model/pis_details_request_model.dart";
import "../../data/repository_imp/pis_details_repository_impl.dart";
import "../../domain/entities/pis_details_entity.dart";
import "../../domain/repositories/pis_details_repository.dart";
import "pis_details_state.dart";
part "pis_details_event.dart";

class PISDetailsBloc extends Bloc<PISDetailsEvent, PISDetailsState> {
  PISDetailsEntity? pisDetailsEntity;
  late PISDetailsRepository pisDetailsRepository;
  late RectifyPisRepository rectifyPisRepository;

  PISDetailsBloc(
      {PISDetailsRepository? pisDetailsRepo,
      RectifyPisRepository? rectifyPisRepo})
      : super(PISDetailsState(key: UniqueKey())) {
    pisDetailsRepository = pisDetailsRepo ??
        PISDetailsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          pisDetailsApi: PISDetailsApi(CollectionNetworkClient().dio),
          //pisDetailsApi: PISDetailsApi(DioHelper.getDioClientMockoon()),
        );
    rectifyPisRepository = rectifyPisRepo ??
        RectifyPisRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            rectifyPisApi: RectifyPisApi(CollectionNetworkClient().dio));

    on<GetPISDetailsEvent>(_getPISDetailsEvent);
    on<ShowRejectedPISDetailsEvent>(_showRejectedPISDetailsEvent);
    on<OnRectifyClickEvent>(_onRectifyClickEvent);
  }

  FutureOr<void> _getPISDetailsEvent(
      GetPISDetailsEvent event, Emitter<PISDetailsState> emit) async {
    emit(state.copyWith(pisDetailsState: PISDetailsStatus.initial));
    final Result<PISDetailsEntity> result = await pisDetailsRepository
        .fetchPISDetails(pisDetailsRequestModel: event.pisDetailsRequestModel);
    if (result is Success<PISDetailsEntity>) {
      pisDetailsEntity = result.data;
      _handleSuccess(emit, result.data);
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }

  void _handleFailure(Emitter<PISDetailsState> emit, Fail failure) {
    emit(state.copyWith(
        pisDetailsState: PISDetailsStatus.failure,
        errorMessage: failure.errorMessage ?? ""));
  }

  void _handleSuccess(
      Emitter<PISDetailsState> emit, PISDetailsEntity? pisDetailsEntity) {
    PISDetailsEntity? entity = pisDetailsEntity;
    emit(state.copyWith(
        pisDetailsState: PISDetailsStatus.success, pisDetailsEntity: entity));
  }

  FutureOr<void> _showRejectedPISDetailsEvent(
      ShowRejectedPISDetailsEvent event, Emitter<PISDetailsState> emit) async {
    emit(state.copyWith(pisDetailsState: PISDetailsStatus.initial));

    pisDetailsEntity = event.rejectedPisDetailsEntity;
    _handleSuccess(emit, event.rejectedPisDetailsEntity);
  }

  FutureOr<void> _onRectifyClickEvent(
      OnRectifyClickEvent event, Emitter<PISDetailsState> emit) async {
    emit(state.copyWith(pisDetailsState: PISDetailsStatus.initial));
    final Result<RectifyPisEntity> result =
        await rectifyPisRepository.fetchRectifiedPisDetails(
            rectifyPisRequestModel: RectifyPisRequestModel(
                pisNo: event.pisDetailsEntity?.payInSlipNo ?? "",
                accountType: (event.pisDetailsEntity?.receiptDataEntity !=
                            null &&
                        event.pisDetailsEntity!.receiptDataEntity!.isNotEmpty)
                    ? event.pisDetailsEntity!.receiptDataEntity!.first
                            .accountType ??
                        ""
                    : "",
                paymentMode: event.pisDetailsEntity?.paymentMode ?? "",
                reason: event.pisDetailsEntity?.reason ?? "",
                reasonType: event.pisDetailsEntity?.reasonType ?? ""));

    if (result is Success<RectifyPisEntity>) {
      result.data.currentPisReceiptsEntity =
          event.pisDetailsEntity?.receiptDataEntity ?? [];
      emit(state.copyWith(
          pisDetailsState: PISDetailsStatus.rectifyPis,
          rectifyPisEntity: result.data));
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }
}
