import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/collection_enums.dart";
import "../../../view_pay_in_slip/data/repository_imp/view_pay_in_slip_repository_impl.dart";
import "../../../view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "../../../view_pay_in_slip/domain/repositories/view_pay_in_slip_repository.dart";
import "../../data/model/cancel_pis_request_model.dart";
import "../../data/repositories_impl/cancel_pis_repository_impl.dart";
import "../../domain/entities/cancel_pis_entity.dart";
import "../../domain/repositories/cancel_pis_repository.dart";
part "cancel_pis_event.dart";
part "cancel_pis_state.dart";

class CancelPISBloc extends Bloc<CancelPISEvent, CancelPISDataState> {
  late ViewPayInSlipRepository viewPayInSlipRepository;
  late CancelPISRepository cancelPISRepository;
  List<ViewPayInSlipEntity> listViewPayInSlips = [];
  int stateCounter = 0;

  CancelPISBloc(
      {ViewPayInSlipRepository? viewPayInSlipRepo,
      CancelPISRepository? cancelPISRepo})
      : super(CancelPISDataState()) {
    viewPayInSlipRepository =
        viewPayInSlipRepo ?? ViewPayInSlipRepositoryImpl();
    cancelPISRepository = cancelPISRepo ?? CancelPISRepositoryImpl();
    on<GetPISListEvent>(_fetchPayInSlips);
    on<SelectAllPISEvent>(_selectAllPIs);
    on<SelectManuallyPISEvent>(_selectManuallyPis);
    on<CancelPISButtonClickEvent>(_cancelPisButtonClick);
  }

  FutureOr<void> _fetchPayInSlips(
      GetPISListEvent event, Emitter<CancelPISDataState> emit) async {
    emit(state.copyWith(cancelPisStateStatus: CancelPISStateStatus.initial));

    final Result<ViewPayInSlipDataEntity> result =
        await viewPayInSlipRepository.fetchViewPayInSlips();
    if (result is Success<ViewPayInSlipDataEntity>) {
      listViewPayInSlips = result.data.viewPayInSlips
          .where((element) => element.statusType == ViewPayInSlipType.created)
          .toList();
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          cancelPisStateStatus: CancelPISStateStatus.pisListSuccess,
          payInSlips: listViewPayInSlips));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          cancelPisStateStatus: CancelPISStateStatus.failure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> _selectAllPIs(
      SelectAllPISEvent event, Emitter<CancelPISDataState> emit) async {
    for (var element in listViewPayInSlips) {
      element.isSelected = event.selectAllValue ?? false;
    }
    emit(state.copyWith(
        key: ValueKey(_uniqueStateCounter()),
        cancelPisStateStatus: CancelPISStateStatus.pisListSuccess,
        payInSlips: listViewPayInSlips,
        isSelectAll: event.selectAllValue,
        enableCancelPisButton: event.selectAllValue));
  }

  FutureOr<void> _selectManuallyPis(
      SelectManuallyPISEvent event, Emitter<CancelPISDataState> emit) async {
    listViewPayInSlips[event.index].isSelected = event.selectedValue ?? false;

    emit(state.copyWith(
      key: ValueKey(_uniqueStateCounter()),
      cancelPisStateStatus: CancelPISStateStatus.pisListSuccess,
      payInSlips: listViewPayInSlips,
      isSelectAll:
          listViewPayInSlips.where((element) => !(element.isSelected)).isEmpty,
      enableCancelPisButton: listViewPayInSlips
          .where((element) => (element.isSelected))
          .isNotEmpty,
    ));
  }

  FutureOr<void> _cancelPisButtonClick(
      CancelPISButtonClickEvent event, Emitter<CancelPISDataState> emit) async {
    emit(state.copyWith(cancelPisStateStatus: CancelPISStateStatus.initial));
    List<ViewPayInSlipEntity>? selectedPisList =
        listViewPayInSlips.where((element) => element.isSelected).toList();
    List<String>? selectPayInSlipNumberList =
        selectedPisList.map((e) => e.payInSlipNo).toList();
    final Result<CancelPISEntity> result = await cancelPISRepository.cancelPis(
        CancelPayInSlipRequestModel(pisNumbers: selectPayInSlipNumberList));
    if (result is Success<CancelPISEntity>) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          cancelPisStateStatus: CancelPISStateStatus.cancelPayInSlipSuccess,
          cancelPISEntity: result.data));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          cancelPisStateStatus: CancelPISStateStatus.cancelPayInSlipFailure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  int _uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }
}
