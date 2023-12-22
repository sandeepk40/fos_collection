import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:meta/meta.dart";

import "../../domain/entities/bank_branch_deposition_entity.dart";

part "bank_branch_deposition_event.dart";
part "bank_branch_deposition_state.dart";

class BankBranchDepositionBloc
    extends Bloc<BankBranchDepositionEvent, BankBranchDepositionState> {
  final BankBranchDepositionEntity bankBranchDepositionEntity;

  BankBranchDepositionBloc(this.bankBranchDepositionEntity)
      : super(BankBranchDepositionState(
          key: UniqueKey(),
          depositionState: BankBranchDepositionStateStatus.initial,
        )) {
    on<SelectPlaceOfDepositEvent>(_selectPlaceOfDeposit);
  }

  FutureOr<void> _selectPlaceOfDeposit(SelectPlaceOfDepositEvent event,
      Emitter<BankBranchDepositionState> emit) {
    emit(state.copyWith(
      depositionState: BankBranchDepositionStateStatus.initial,
    ));
    bankBranchDepositionEntity.placeOfDepositType = event.placeOfDepositType;
    emit(state.copyWith(
      depositionState:
          BankBranchDepositionStateStatus.selectePlaceOfDepositType,
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }
}
