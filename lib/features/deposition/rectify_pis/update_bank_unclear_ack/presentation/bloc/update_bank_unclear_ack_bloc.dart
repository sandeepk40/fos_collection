import "dart:async";

import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../../network/network_service.dart";
import "../../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../../../disposition/record_ptp/data/datasource/remote/undeposited_payments_api.dart";
import "../../../../../disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "../../../../../disposition/record_ptp/domain/repositories/undeposited_payments_repository.dart";
import "../../../../bank_branch_deposition/data/datasource/remote/submit_bank_branch_deposition_api.dart";
import "../../../../bank_branch_deposition/data/datasource/remote/user_bank_list_api.dart";
import "../../../../bank_branch_deposition/data/model/bank_branch_deposition_response_model.dart";
import "../../../../bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "../../../../bank_branch_deposition/data/repository_imp/user_bank_list_repository_impl.dart";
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
  late UserBankListRepository userBankListRepository;
  late UnDepositedPaymentsRepository unDepositedPaymentsRepository;
  late UserInfoRepository userInfoRepository;

  UpdateBankUnclearAckBloc({
    BankBranchDepositionRepository? bankBranchDepositionRepository,
    UserBankListRepository? userBankListRepository,
    UnDepositedPaymentsRepository? unDepositedPaymentsRepository,
    UserInfoRepository? userInfoRepository,
  }) : super(UpdateBankUnclearAckState(key: UniqueKey())) {
    this.bankBranchDepositionRepository = bankBranchDepositionRepository ??
        BankBranchDepositionRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          bankBranchDepositionApi: SubmitBankBranchDepositionApi(
            // DioHelper.getDioClientMockoon(),
            CollectionNetworkClient().dio,
          ),
        );
    this.userBankListRepository = userBankListRepository ??
        UserBankListRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            userBankListApi: UserBankListApi(
              // DioHelper.getDioClientMockoon(),
              CollectionNetworkClient().dio,
            ));
    this.unDepositedPaymentsRepository = unDepositedPaymentsRepository ??
        UnDepositedPaymentsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          unDepositedPaymentsApi:
              UnDepositedPaymentsApi(CollectionNetworkClient().dio),
        );
//TODO: Sanjay please check below lines was giving compile time errors
    // this.userInfoRepository = userInfoRepository ??
    //     UserInfoRepositoryImpl(
    //         userInfoDataDBSource:
    //             UserInfoDataDBSourceImpl(buildNumber: databaseSchemaVersion));

    on<GetInitialDetailsEvent>(_getInitialDetails);
    on<SelectAcknowledgmentSlipEvent>(_selectAcknowledgmentSlip);
    on<GetBankListMappedToUserEvent>(_getBankListMappedToUser);
    on<SelectBankAccountEvent>(_selectBankAccount);
    on<SubmitBankBranchDepositionEvent>(_submitBankBranchDeposition);
  }

  FutureOr<void> _getInitialDetails(GetInitialDetailsEvent event,
      Emitter<UpdateBankUnclearAckState> emit) async {
    bankBranchDepositionEntity = event.bankBranchDepositionEntity;
    add(GetBankListMappedToUserEvent());
    final UserInfoEntity userInfoEntity =
        await userInfoRepository.getUserInfo();
    bankBranchDepositionEntity.executiveBranchCode = userInfoEntity.branchCode;
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: _validateData(),
        depositionState: UpdateBankUnclearAckStateStatus.initial,
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  FutureOr<void> _selectAcknowledgmentSlip(SelectAcknowledgmentSlipEvent event,
      Emitter<UpdateBankUnclearAckState> emit) {
    bankBranchDepositionEntity.listBankBranchAckPisEntity.first
        .selectedAckSlipImage = event.selectedAcknowledgmentSlipImage;

    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: _validateData(),
        depositionState: UpdateBankUnclearAckStateStatus.loaded,
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  FutureOr<void> _getBankListMappedToUser(GetBankListMappedToUserEvent event,
      Emitter<UpdateBankUnclearAckState> emit) async {
    emit(state.copyWith(
        depositionState: UpdateBankUnclearAckStateStatus.loading));
    final UserInfoEntity userInfoEntity =
        await userInfoRepository.getUserInfo();

    Result<List<MappedBankDetailEntity>> result =
        await userBankListRepository.getBankListMappedToUser(
      branchCode: userInfoEntity.branchCode ?? "",
    );

    if (result is Success<List<MappedBankDetailEntity>>) {
      bankBranchDepositionEntity.listBankDetails = result.data;
      emit(state.copyWith(
          key: UniqueKey(),
          depositionState: UpdateBankUnclearAckStateStatus.loaded,
          bankBranchDepositionEntity: bankBranchDepositionEntity));
    } else if (result is Fail) {
      emit(
        state.copyWith(
            key: UniqueKey(),
            depositionState: UpdateBankUnclearAckStateStatus.failure,
            errorMessage: (result as Fail).errorMessage),
      );
    }
  }

  FutureOr<void> _selectBankAccount(
      SelectBankAccountEvent event, Emitter<UpdateBankUnclearAckState> emit) {
    if (bankBranchDepositionEntity.listBankDetails?.isNotEmpty == true) {
      bankBranchDepositionEntity
              .listBankBranchAckPisEntity.first.selectedMappedBankDetailEntity =
          event.selectedMappedBankDetailEntity;
      emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: _validateData(),
        depositionState: UpdateBankUnclearAckStateStatus.loaded,
        bankBranchDepositionEntity: bankBranchDepositionEntity,
      ));
    }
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
            key: UniqueKey(),
            depositionState:
                UpdateBankUnclearAckStateStatus.submitDepositionSuccess));
      } else if (result is Fail) {
        emit(
          state.copyWith(
              key: UniqueKey(),
              depositionState: UpdateBankUnclearAckStateStatus.failure,
              errorMessage: (result as Fail).errorMessage),
        );
      }
    } else {
      return;
    }
  }

  bool _validateData() {
    if (bankBranchDepositionEntity.placeOfDepositType == null) {
      return false;
    }

    if (bankBranchDepositionEntity.placeOfDepositType ==
        PlaceOfDepositType.bank) {
      final listBankBranchAckPisEntity =
          bankBranchDepositionEntity.listBankBranchAckPisEntity;
      if (listBankBranchAckPisEntity.isNotEmpty) {
        if (listBankBranchAckPisEntity.first.selectedMappedBankDetailEntity ==
                null ||
            listBankBranchAckPisEntity.first.selectedAckSlipImage == null) {
          return false;
        }
      }
    }
    return true;
  }
}
