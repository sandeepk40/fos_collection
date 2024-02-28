import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../nach/presentation/bloc/select_bank_account_event.dart";
import "../../../nach/presentation/bloc/select_bank_account_state.dart";
import "../../data/model/get_bank_accounts_request_model.dart";
import "../../data/repository_impl/bank_accounts_repository_impl.dart";
import "../../domain/entities/select_bank_account_entity.dart";
import "../../domain/repository/bank_accounts_repository.dart";

class SelectBankAccountBloc
    extends Bloc<SelectBankAccountEvent, SelectBankAccountState> {
  late BankAccountsRepository bankAccountsRepository;
  late Map<String, String> borrowerCoBorrowersMap;
  SelectBankAccountBloc({BankAccountsRepository? bankAccountsRepository})
      : super(SelectBankAccountState(status: SelectBankAccountStatus.initial)) {
    this.bankAccountsRepository = bankAccountsRepository ??
        BankDetailsRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    on<SelectBankAccountInitialEvent>(_getBankAccountsList);
    on<OnChangeSelectBankAccountEvent>(_getSelectedAccount);
    on<SelectTypeOfCustomerEvent>(_getAccountHolderName);
    on<ClearDropDownValuesEvent>(_clearDropDownValues);
    on<ValidateAccountNumberEvent>(_validateAccountNumber);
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
        selectBankAccountListEntity: state.selectBankAccountListEntity,
        status: SelectBankAccountStatus.success));
  }

  Future<void> _getAccountHolderName(SelectTypeOfCustomerEvent event,
      Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(
        customerType: event.customerType,
        accountName: borrowerCoBorrowersMap[event.customerType],
        status: SelectBankAccountStatus.bottomSheetStatus));
  }

  Future<void> _clearDropDownValues(ClearDropDownValuesEvent event,
      Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(
        accountName: "",
        customerType: "",
        status: SelectBankAccountStatus.bottomSheetStatus));
  }

  Future<void> _getBankAccountsList(SelectBankAccountInitialEvent event,
      Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(status: SelectBankAccountStatus.loading));
    borrowerCoBorrowersMap = event.borrowerCoBorrowersMap;
    GetBankAccountsRequestModel requestModel =
        GetBankAccountsRequestModel(hpaNumber: event.hpaNumber);
    final Result<SelectBankAccountListEntity> result =
        await bankAccountsRepository.fetchBankAccountsData(requestModel);
    if (result is Success<SelectBankAccountListEntity>) {
      emit(state.copyWith(
          selectedAccount:
              result.data.accountList.first.accountNumber.toString(),
          selectBankAccountListEntity: result.data,
          status: SelectBankAccountStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }

  Future<void> _validateAccountNumber(ValidateAccountNumberEvent event,
      Emitter<SelectBankAccountState> emit) async {
    if (state.selectBankAccountListEntity?.accountList
            .any((e) => e.accountNumber == event.accountNumber) ??
        false) {
      emit(state.copyWith(
          accountNumberErrMessage: "Account already exist",
          status: SelectBankAccountStatus.bottomSheetStatus));
    }
    else if (event.accountNumber.length<16) {
      emit(state.copyWith(
          accountNumberErrMessage: "Invalid account number",
          status: SelectBankAccountStatus.bottomSheetStatus));
    }
  }

  @override
  Future<void> close() {
    return super.close();
  }
}
