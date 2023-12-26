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
    on<SelectBankBranchAndCodeEvent>(_selectBankBranchAndCode);

    this.bankBranchDepositionRepository = bankBranchDepositionRepository ??
        BankBranchDepositionRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
        );
  }

  FutureOr<void> _selectPlaceOfDeposit(SelectPlaceOfDepositEvent event,
      Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity.placeOfDepositType = event.placeOfDepositType;
    if (event.placeOfDepositType == PlaceOfDepositType.bank) {
      bankBranchDepositionEntity.bankBranch = null;
      bankBranchDepositionEntity.bankBranchCode = null;
    } else if (event.placeOfDepositType == PlaceOfDepositType.mmfslBranch) {
      bankBranchDepositionEntity.bankName = null;
      bankBranchDepositionEntity.selectedAcknowledgmentSlipImage = null;
    }
    emit(state.copyWith(
      key: UniqueKey(),
      isSubmitEnable: _validateData(),
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _searchBankBranchAndCode(SearchBankBranchAndCode event,
      Emitter<BankBranchDepositionState> emit) async {
    final List<BankMasterDB> listBankBranchAndCode =
        bankBranchDepositionRepository
            .getBankBranchAndCodeListInMasterDb(event.searchString);
    bankBranchDepositionEntity.listBankMasterDB = listBankBranchAndCode;
    bankBranchDepositionEntity.listBankBranchAndCode = listBankBranchAndCode
        .map((e) => "${e.bankBranch ?? ""} - ${e.bankBranchCode ?? ""}")
        .toList();
    emit(state.copyWith(
      key: UniqueKey(),
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _selectAcknowledgmentSlipEvent(
      SelectAcknowledgmentSlipEvent event,
      Emitter<BankBranchDepositionState> emit) {
    emit(state.copyWith(
      key: UniqueKey(),
      isSubmitEnable: _validateData(),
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
        isSubmitEnable: _validateData(),
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  FutureOr<void> _selectBankBranchAndCode(SelectBankBranchAndCodeEvent event,
      Emitter<BankBranchDepositionState> emit) {
    if (bankBranchDepositionEntity.listBankMasterDB?.isEmpty ?? true) {
      return false;
    }
    final bankMasterDB =
        bankBranchDepositionEntity.listBankMasterDB![event.index ?? 0];
    bankBranchDepositionEntity.bankBranch = bankMasterDB.bankBranch;
    bankBranchDepositionEntity.bankBranchCode = bankMasterDB.bankBranchCode;
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: _validateData(),
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  bool _validateData() {
    if (bankBranchDepositionEntity.placeOfDepositType == null) {
      return false;
    }

    if (bankBranchDepositionEntity.placeOfDepositType ==
        PlaceOfDepositType.bank) {
      if (bankBranchDepositionEntity.bankName?.isEmpty ?? true) {
        return false;
      }
      if (bankBranchDepositionEntity.selectedAcknowledgmentSlipImage == null) {
        return false;
      }
    }

    if (bankBranchDepositionEntity.placeOfDepositType ==
        PlaceOfDepositType.mmfslBranch) {
      if ((bankBranchDepositionEntity.bankBranch?.isEmpty ?? true) ||
          (bankBranchDepositionEntity.bankBranchCode?.isEmpty ?? true)) {
        return false;
      }
    }
    return true;
  }
}
