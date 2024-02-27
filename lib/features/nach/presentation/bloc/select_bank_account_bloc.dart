import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../nach/presentation/bloc/select_bank_account_event.dart";
import "../../../nach/presentation/bloc/select_bank_account_state.dart";
import "../../data/model/get_bank_details_request_model.dart";
import "../../data/repository_impl/get_bank_details_repository_impl.dart";
import '../../domain/entities/select_bank_account_entity.dart';
import "../../domain/repository/get_bank_details_repository.dart";

class SelectBankAccountBloc
    extends Bloc<SelectBankAccountEvent, SelectBankAccountState> {
  late GetBankDetailsRepository getBankDetailsRepository;
  SelectBankAccountBloc({GetBankDetailsRepository? getBankDetailsRepository})
      : super(SelectBankAccountState(status: SelectBankAccountStatus.initial)) {
    this.getBankDetailsRepository = getBankDetailsRepository ??
        GetBankDetailsRepositoryImpl(networkInfo: NetworkConnectivityInfo());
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
        selectBankAccountListEntity: state.selectBankAccountListEntity,
        status: SelectBankAccountStatus.success));
  }

  Future<void> _getBankAccountsList(SelectBankAccountInitialEvent event,
      Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(status: SelectBankAccountStatus.loading));
    //TODO: ADD request param
    GetBankDetailsRequestModel requestModel =
        GetBankDetailsRequestModel(hpaNumber: "");
    final Result<SelectBankAccountListEntity> result =
        await getBankDetailsRepository
            .fetchBankAccountDetailsData(requestModel);
    if (result is Success<SelectBankAccountListEntity>) {
      emit(state.copyWith(
          selectedAccount: result.data.accountList.first.accountNumber.toString(),
          selectBankAccountListEntity: result.data,
          status: SelectBankAccountStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}
