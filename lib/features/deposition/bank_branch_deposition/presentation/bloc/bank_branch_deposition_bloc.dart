import "dart:async";
import "package:bloc/bloc.dart";
import "package:database/master/tables/bank_master.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";
import "package:network/utils/connectivity_info.dart";

import "../../data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "../../domain/entities/bank_branch_deposition_entity.dart";
import "../../domain/repositories/bank_branch_deposition_repository.dart";

part "bank_branch_deposition_event.dart";
part "bank_branch_deposition_state.dart";

class BankBranchDepositionBloc
    extends Bloc<BankBranchDepositionEvent, BankBranchDepositionState> {
  late BankBranchDepositionEntity bankBranchDepositionEntity;
  late BankBranchDepositionRepository bankBranchDepositionRepository;

  BankBranchDepositionBloc(
      {BankBranchDepositionRepository? bankBranchDepositionRepository})
      : super(BankBranchDepositionState(key: UniqueKey())) {
    on<GetInitialDetailsEvent>(_getInitialDetails);
    on<SelectPlaceOfDepositEvent>(_selectPlaceOfDeposit);
    on<SearchBankBranchAndCode>(_searchBankBranchAndCode);
    on<SelectAcknowledgmentSlipEvent>(_selectAcknowledgmentSlipEvent);

    this.bankBranchDepositionRepository = bankBranchDepositionRepository ??
        BankBranchDepositionRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
        );
  }

  FutureOr<void> _selectPlaceOfDeposit(SelectPlaceOfDepositEvent event,
      Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity.placeOfDepositType=event.placeOfDepositType;
    emit(state.copyWith(
      key: UniqueKey(),
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _searchBankBranchAndCode(SearchBankBranchAndCode event,
      Emitter<BankBranchDepositionState> emit) async {
    final List<BankMasterDB> listBankBranchAndCode =
        await bankBranchDepositionRepository
            .getBankBranchAndCodeListInMasterDb(event.searchString);
    final List<String> listBankBranchAndCodeStr = listBankBranchAndCode
        .map((e) => "${e.bankBranch ?? ""} - ${e.bankBranchCode ?? ""}")
        .toList();
    emit(state.copyWith(
      key: UniqueKey(),
      bankBranchDepositionEntity: bankBranchDepositionEntity.copyWith(
          listBankBranchAndCode: listBankBranchAndCodeStr),
    ));
  }

  FutureOr<void> _selectAcknowledgmentSlipEvent(
      SelectAcknowledgmentSlipEvent event,
      Emitter<BankBranchDepositionState> emit) {
    emit(state.copyWith(
      key: UniqueKey(),
      bankBranchDepositionEntity: bankBranchDepositionEntity.copyWith(
        selectedAcknowledgmentSlipImage: event.selectedAcknowledgmentSlipImage,
      ),
    ));
  }

  FutureOr<void> _getInitialDetails(
      GetInitialDetailsEvent event, Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity = event.bankBranchDepositionEntity;
    emit(state.copyWith(
        key: UniqueKey(),
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }
}
