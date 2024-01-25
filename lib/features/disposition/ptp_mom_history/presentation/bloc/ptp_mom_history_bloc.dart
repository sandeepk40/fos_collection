import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/ptp_mom_history_api.dart";
import "../../data/repository_impl/ptp_mom_history_repository_impl.dart";
import "../../domain/entities/ptp_mom_history_entity.dart";
import "../../domain/repositories/ptp_mom_history_repository.dart";

part 'ptp_mom_history_event.dart';

part 'ptp_mom_history_state.dart';

class PtpMomHistoryBloc
    extends Bloc<PtpMomHistoryEvent, PtpMomHistoryDataState> {
  late PtpMomHistoryRepository ptpMomHistoryRepository;

  PtpMomHistoryBloc({PtpMomHistoryRepository? ptpMomHistoryRepo})
      : super(PtpMomHistoryDataState()) {
    ptpMomHistoryRepository = ptpMomHistoryRepo ??
        PtpMomHistoryRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          ptpMomHistoryApi: PtpMomHistoryApi(CollectionNetworkClient().dio),
        );
    on<IntialDataEvent>(_fetchIntialData);
    on<OnTapPtpMomChipFilterTypeEvent>(_filterPtpMomHistory);
    on<PtpMomHistoryApiEvent>(_fetchPtpMomHistory);
  }

  List<PtpMomHistoryEntity>? filterListAccordingFilterType(
      PtpMomHistoryFilterType ptpMomHistoryFilterType) {
    return ptpMomHistoryFilterType == PtpMomHistoryFilterType.ptpHistory
        ? state.ptpMomHistoryDataEntity?.ptpMomHistory
            .where(
                (obj) => obj.filterType == PtpMomHistoryFilterType.ptpHistory)
            .toList()
        : state.ptpMomHistoryDataEntity?.ptpMomHistory
            .where((obj) => obj.filterType == PtpMomHistoryFilterType.allMom)
            .toList();
  }

  FutureOr<void> _filterPtpMomHistory(OnTapPtpMomChipFilterTypeEvent event,
      Emitter<PtpMomHistoryDataState> emit) async {
    emit(state.copyWith(
        ptpMomHistoryStatus: PtpMomHistoryStatus.ptpMomHistorySuccess,
        ptpMomHistoryDataEntity: PtpMomHistoryDataEntity(
            ptpMomHistory:
                filterListAccordingFilterType(event.ptpMomHistoryFilterType) ??
                    [])));
  }

  FutureOr<void> _fetchPtpMomHistory(
      PtpMomHistoryApiEvent event, Emitter<PtpMomHistoryDataState> emit) async {
    emit(state.copyWith(
        hpaNumber: event.hpaNumber,
        ptpMomHistoryStatus: PtpMomHistoryStatus.loading));
    // await Future.delayed(Duration(seconds: 5));
    final Result<PtpMomHistoryDataEntity> result =
        await ptpMomHistoryRepository.fetchPtpMomHistory(event.hpaNumber);
    if (result is Success<PtpMomHistoryDataEntity>) {
      if(result.data.ptpMomHistory.isNotEmpty) {
        state.copyWith(
            ptpMomHistoryDataEntity: PtpMomHistoryDataEntity(
                ptpMomHistory: result.data.ptpMomHistory));
        emit(state.copyWith(
            isSearched: event.isSearch,
            ptpMomHistoryStatus: PtpMomHistoryStatus.ptpMomHistorySuccess,
            ptpMomHistoryDataEntity: PtpMomHistoryDataEntity(
                ptpMomHistory: filterListAccordingFilterType(
                    PtpMomHistoryFilterType.ptpHistory) ??
                    [])));
      }else{
        emit(state.copyWith(
            ptpMomHistoryStatus: PtpMomHistoryStatus.ptpMomHistoryFailure,
            errorMessage: (result as Fail).errorMessage ?? ""));
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          ptpMomHistoryStatus: PtpMomHistoryStatus.ptpMomHistoryFailure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> _fetchIntialData(
      IntialDataEvent event, Emitter<PtpMomHistoryDataState> emit) async {
    if (event.hpaNumber.isNotEmpty) {
      add(PtpMomHistoryApiEvent(hpaNumber: event.hpaNumber));
    } else {
      emit(state.copyWith(
          isSearched: true,
          hpaNumber: event.hpaNumber,
          ptpMomHistoryStatus: PtpMomHistoryStatus.initial));
    }
  }
}
