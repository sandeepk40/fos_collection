import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../network/network_service.dart";
import '../../../history_details/data/datasource/remote/attachment_download_api.dart';
import "../../data/datasource/remote/disposition_history_api.dart";
import '../../../history_details/data/repository_impl/attachment_download_repository_impl.dart';
import "../../data/repository_impl/disposition_history_repository_impl.dart";
import "../../domain/entities/disposition_history_entity.dart";
import '../../../history_details/domain/repositories/attachment_download_repository.dart';
import "../../domain/repositories/disposition_history_repository.dart";

part "disposition_history_event.dart";

part "disposition_history_state.dart";

class DispositionHistoryBloc
    extends Bloc<DispositionHistoryEvent, DispositionHistoryDataState> {
  late DispositionHistoryRepository ptpMomHistoryRepository;

  DispositionHistoryBloc(
      {DispositionHistoryRepository? ptpMomHistoryRepo,
      AttachmentDownloadRepository? attachmentDownloadRepository})
      : super(DispositionHistoryDataState()) {
    ptpMomHistoryRepository = ptpMomHistoryRepo ??
        DispositionHistoryRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          ptpMomHistoryApi:
              DispositionHistoryApi(CollectionNetworkClient().dio),
        );
    on<IntialDataEvent>(_fetchIntialData);
    on<OnTapDispositionHistoryChipFilterTypeEvent>(_filterDispositionHistory);
    on<DispositionHistoryApiEvent>(_fetchDispositionHistory);
  }

  List<DispositionHistoryEntity>? filterListAccordingFilterType(
      DispositionHistoryFilterType ptpMomHistoryFilterType,
      List<DispositionHistoryEntity> dispositionHistoryEntity) {
    return ptpMomHistoryFilterType == DispositionHistoryFilterType.ptpHistory
        ? dispositionHistoryEntity
            .where((obj) =>
                obj.actionCode ==
                    DispositionHistoryActionCodes.ptp.actionCode ||
                obj.actionCode ==
                    DispositionHistoryActionCodes.ptpWalkInBr.actionCode)
            .toList()
        : dispositionHistoryEntity.take(6).toList();
  }

  FutureOr<void> _filterDispositionHistory(
      OnTapDispositionHistoryChipFilterTypeEvent event,
      Emitter<DispositionHistoryDataState> emit) async {
    emit(state.copyWith(
        dispositionHistoryStatus: event.dispositionHistoryFilterType ==
                DispositionHistoryFilterType.ptpHistory
            ? DispositionHistoryStatus.dispositionHistorySuccess
            : DispositionHistoryStatus.allMomHistorySuccess,
        dispositionHistoryEntity: filterListAccordingFilterType(
            event.dispositionHistoryFilterType,
            state.dispositionHistory ?? [])));
  }

  FutureOr<void> _fetchDispositionHistory(DispositionHistoryApiEvent event,
      Emitter<DispositionHistoryDataState> emit) async {
    emit(state.copyWith(
        hpaNumber: event.hpaNumber,
        dispositionHistoryStatus: DispositionHistoryStatus.loading));
    final Result<List<DispositionHistoryEntity>> result =
        await ptpMomHistoryRepository.fetchDispositionHistory(event.hpaNumber);
    if (result is Success<List<DispositionHistoryEntity>>) {
      if (result.data.isNotEmpty) {
        emit(DispositionHistoryDataState(
            isSearched: event.isSearch,
            hpaNumber: event.hpaNumber,
            dispositionHistoryStatus:
                DispositionHistoryStatus.dispositionHistorySuccess,
            dispositionHistory: result.data,
            dispositionHistoryEntity: filterListAccordingFilterType(
                DispositionHistoryFilterType.ptpHistory, result.data)));
      } else {
        emit(state.copyWith(
            dispositionHistoryStatus:
                DispositionHistoryStatus.dispositionHistoryNotfound));
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          dispositionHistoryStatus:
              DispositionHistoryStatus.dispositionHistoryFailure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> _fetchIntialData(
      IntialDataEvent event, Emitter<DispositionHistoryDataState> emit) async {
    if (event.hpaNumber.isNotEmpty) {
      add(DispositionHistoryApiEvent(hpaNumber: event.hpaNumber));
    } else {
      emit(state.copyWith(
          isSearched: true,
          hpaNumber: event.hpaNumber,
          dispositionHistoryStatus: DispositionHistoryStatus.initial));
    }
  }
}
