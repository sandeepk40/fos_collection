import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";

import "../../domain/entities/bank_branch_deposition_entity.dart";

part "bank_branch_deposition_event.dart";
part "bank_branch_deposition_state.dart";

class BankBranchDepositionBloc
    extends Bloc<BankBranchDepositionEvent, BankBranchDepositionState> {
  late BankBranchDepositionEntity bankBranchDepositionEntity;

  BankBranchDepositionBloc() : super(BankBranchDepositionState()) {
    on<BankBranchDepositionEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
