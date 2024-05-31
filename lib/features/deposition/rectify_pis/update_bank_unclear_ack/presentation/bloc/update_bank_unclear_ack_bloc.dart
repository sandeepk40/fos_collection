import "dart:async";

import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../../network/network_service.dart";
import "../../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../../../disposition/record_ptp/data/datasource/remote/undeposited_payments_api.dart";
import "../../../../../disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "../../../../../disposition/record_ptp/domain/repositories/undeposited_payments_repository.dart";
import "../../../../bank_branch_deposition/data/datasource/remote/submit_bank_branch_deposition_api.dart";
import "../../../../bank_branch_deposition/data/model/bank_branch_deposition_response_model.dart";
import "../../../../bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "../../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../../bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "../../../../bank_branch_deposition/domain/repositories/bank_branch_deposition_repository.dart";
import "../../../../bank_branch_deposition/domain/repositories/user_bank_list_repository.dart";

part "update_bank_unclear_ack_event.dart";
part "update_bank_unclear_ack_state.dart";

class UpdateBankUnclearAckBloc
    extends Bloc<UpdateBankUnclearAckEvent, UpdateBankUnclearAckState> {
  late BankBranchDepositionEntity bankBranchDepositionEntity;
  late BankBranchDepositionRepository bankBranchDepositionRepository;
  late UnDepositedPaymentsRepository unDepositedPaymentsRepository;
  late UserInfoRepository userInfoRepository;
  int counter = 0;

  UpdateBankUnclearAckBloc({
    BankBranchDepositionRepository? bankBranchDepositionRepository,
    UserBankListRepository? userBankListRepository,
    UnDepositedPaymentsRepository? unDepositedPaymentsRepository,
    UserInfoRepository? userInfoRepository,
  }) : super(UpdateBankUnclearAckState(key: ValueKey(0))) {
    this.bankBranchDepositionRepository = bankBranchDepositionRepository ??
        BankBranchDepositionRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          bankBranchDepositionApi: SubmitBankBranchDepositionApi(
            // DioHelper.getDioClientMockoon(),
            CollectionNetworkClient().dio,
          ),
        );

    this.unDepositedPaymentsRepository = unDepositedPaymentsRepository ??
        UnDepositedPaymentsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          unDepositedPaymentsApi:
              UnDepositedPaymentsApi(CollectionNetworkClient().dio),
        );
    this.userInfoRepository = userInfoRepository ?? UserInfoRepositoryImpl();

    on<GetInitialDetailsEvent>(_getInitialDetails);
    on<SelectAcknowledgmentSlipEvent>(_selectAcknowledgmentSlip);
    on<SubmitBankBranchDepositionEvent>(_submitBankBranchDeposition);
    on<DeleteServerImageEvent>(_deleteServerImage);
  }

  FutureOr<void> _getInitialDetails(GetInitialDetailsEvent event,
      Emitter<UpdateBankUnclearAckState> emit) async {
    bankBranchDepositionEntity = event.bankBranchDepositionEntity;
    final UserInfoEntity userInfoEntity =
        await userInfoRepository.getUserInfo();
    bankBranchDepositionEntity.executiveBranchCode = userInfoEntity.branchCode;
    if (bankBranchDepositionEntity.listAckPisEntity.length == 1) {
      bankBranchDepositionEntity.listAckPisEntity[0].acknowledgementSlip = null;
      bankBranchDepositionEntity.listAckPisEntity[0].acknowledgementSlipName =
          null;
      bankBranchDepositionEntity.listAckPisEntity[0].ackIndex = null;
    }
    emit(state.copyWith(
        key: ValueKey(counter++),
        isSubmitEnable: _validateData(),
        depositionState: UpdateBankUnclearAckStateStatus.initial,
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  FutureOr<void> _selectAcknowledgmentSlip(SelectAcknowledgmentSlipEvent event,
      Emitter<UpdateBankUnclearAckState> emit) async {
    bankBranchDepositionEntity.listAckPisEntity[event.index]
        .selectedAckSlipImage = event.selectedAcknowledgmentSlipImage;
    bankBranchDepositionEntity
        .listAckPisEntity[event.index].acknowledgementSlip = null;
    bankBranchDepositionEntity
        .listAckPisEntity[event.index].acknowledgementSlipName = null;
    bankBranchDepositionEntity.listAckPisEntity[event.index].ackIndex = null;
    emit(state.copyWith(
        key: ValueKey(counter++),
        isSubmitEnable: _validateData(),
        depositionState: UpdateBankUnclearAckStateStatus.loaded,
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  FutureOr<void> _submitBankBranchDeposition(
      SubmitBankBranchDepositionEvent event,
      Emitter<UpdateBankUnclearAckState> emit) async {
    if (_validateData()) {
      emit(state.copyWith(
          depositionState: UpdateBankUnclearAckStateStatus.loading));
      Result<BankBranchDepositionResponseModel> result =
          await bankBranchDepositionRepository
              .submitBankBranchDeposition(bankBranchDepositionEntity);
      if (result is Success<BankBranchDepositionResponseModel>) {
        //Calling unDepositedPayments Api and storing in DB
        await unDepositedPaymentsRepository.fetchUnDepositedPayments();
        emit(state.copyWith(
            key: ValueKey(counter++),
            depositionState:
                UpdateBankUnclearAckStateStatus.submitDepositionSuccess));
      } else if (result is Fail) {
        emit(
          state.copyWith(
              key: ValueKey(counter++),
              depositionState: UpdateBankUnclearAckStateStatus.failure,
              errorMessage: (result as Fail).errorMessage),
        );
      }
    } else {
      return;
    }
  }

  FutureOr<void> _deleteServerImage(DeleteServerImageEvent event,
      Emitter<UpdateBankUnclearAckState> emit) async {
    bankBranchDepositionEntity
        .listAckPisEntity[event.index].acknowledgementSlip = null;
    bankBranchDepositionEntity
        .listAckPisEntity[event.index].acknowledgementSlipName = null;
    emit(state.copyWith(
        key: ValueKey(counter++),
        isSubmitEnable: _validateData(),
        depositionState: UpdateBankUnclearAckStateStatus.loaded,
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  bool _validateData() {
    if (bankBranchDepositionEntity.placeOfDepositType == null) {
      return false;
    }
    if (bankBranchDepositionEntity.placeOfDepositType ==
        PlaceOfDepositType.bank) {
      if (bankBranchDepositionEntity.selectedBankDetailEntity == null) {
        return false;
      }
      if (bankBranchDepositionEntity.listAckPisEntity.isEmpty) {
        return false;
      }
      for (var element in bankBranchDepositionEntity.listAckPisEntity) {
        if (element.selectedAckSlipImage == null &&
            element.acknowledgementSlip == null) {
          return false;
        }
      }
    }
    return true;
  }
}
