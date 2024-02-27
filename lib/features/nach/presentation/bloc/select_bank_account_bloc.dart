import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";

import "../../../nach/presentation/bloc/select_bank_account_event.dart";
import "../../../nach/presentation/bloc/select_bank_account_state.dart";
import "../../domain/select_bank_account_entity.dart";

class SelectBankAccountBloc
    extends Bloc<SelectBankAccountEvent, SelectBankAccountState> {
  SelectBankAccountBloc()
      : super(SelectBankAccountState(status: SelectBankAccountStatus.initial)) {
    on<SelectBankAccountInitialEvent>(_getBankAccountsList);
    on<OnChangeSelectBankAccountEvent>(_getSelectedAccount);
  }

  void handleFailure(Emitter<SelectBankAccountState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: SelectBankAccountStatus.failure));
  }

  Future<void> _getSelectedAccount(OnChangeSelectBankAccountEvent event,
      Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(
        selectedAccount: event.selectedAccount,
        selectBankAccountListEntity: SelectBankAccountListEntity(),
        status: SelectBankAccountStatus.success));
  }

  Future<void> _getBankAccountsList(SelectBankAccountInitialEvent event,
      Emitter<SelectBankAccountState> emit) async {
    //emit(state.copyWith(status: SelectBankAccountStatus.loading));

    emit(state.copyWith(
        selectedAccount: "1233455667",
        selectBankAccountListEntity: SelectBankAccountListEntity(),
        status: SelectBankAccountStatus.success));
  }
}
