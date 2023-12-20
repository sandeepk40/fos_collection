import "dart:async";

import "package:bloc/bloc.dart";
import "package:meta/meta.dart";

part "bank_branch_deposition_event.dart";
part "bank_branch_deposition_state.dart";

class BankBranchDepositionBloc extends Bloc<BankBranchDepositionEvent, BankBranchDepositionState> {
  BankBranchDepositionBloc() : super(BankBranchDepositionInitial()) {
    on<BankBranchDepositionEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
