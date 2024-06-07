import "dart:async";
import "package:bloc/bloc.dart";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:image_picker/image_picker.dart";
import "package:network/networkmanager/dio_network_manager.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/network_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../../common/user_location/data/local/user_location_db_data_source.dart";
import "../../../../disposition/record_ptp/data/datasource/remote/undeposited_payments_api.dart";
import "../../../../disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "../../../../disposition/record_ptp/domain/repositories/undeposited_payments_repository.dart";
import "../../data/model/bank_branch_deposition_response_model.dart";
import "../../data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "../../data/repository_imp/mmfsl_branch_list_repository_impl.dart";
import "../../data/repository_imp/user_bank_list_repository_impl.dart";
import "../../domain/entities/bank_branch_ack_pis_entity.dart";
import "../../data/datasource/remote/mmfsl_branch_list_api.dart";
import "../../data/datasource/remote/submit_bank_branch_deposition_api.dart";
import "../../data/datasource/remote/user_bank_list_api.dart";

import "../../domain/entities/bank_branch_deposition_entity.dart";
import "../../domain/entities/mapped_bank_detail_entity.dart";
import "../../domain/entities/mmfsl_branch_detail_entity.dart";
import "../../domain/repositories/bank_branch_deposition_repository.dart";
import "../../domain/repositories/mffsl_branch_list_repository.dart";
import "../../domain/repositories/user_bank_list_repository.dart";

part "bank_branch_deposition_event.dart";
part "bank_branch_deposition_state.dart";

class BankBranchDepositionBloc
    extends Bloc<BankBranchDepositionEvent, BankBranchDepositionState> {
  late BankBranchDepositionEntity bankBranchDepositionEntity;
  late BankBranchDepositionRepository bankBranchDepositionRepository;
  late MMFSLBranchListRepository mmfslBranchListRepository;
  late UserBankListRepository userBankListRepository;
  late UnDepositedPaymentsRepository unDepositedPaymentsRepository;
  late UserInfoRepository userInfoRepository;
  late SystemStatusManager systemStatusManager;
  late List<MMFSLBranchDetailEntity> listMMFSLBranchDetailEntity = [];
  late UserLocationDbDataSourceImpl userLocationDbDataSourceImpl;

  BankBranchDepositionBloc(
      {BankBranchDepositionRepository? bankBranchDepositionRepository,
      UnDepositedPaymentsRepository? unDepositedPaymentsRepository,
      MMFSLBranchListRepository? mmfslBranchListRepository,
      UserBankListRepository? userBankListRepository,
      UserInfoRepository? userInfoRepository,
      UserLocationDbDataSourceImpl? userLocationDbDataSourceImpl,
      SystemStatusManager? systemStatusManagerImp})
      : super(BankBranchDepositionState(key: UniqueKey())) {
    this.bankBranchDepositionRepository = bankBranchDepositionRepository ??
        BankBranchDepositionRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          bankBranchDepositionApi: SubmitBankBranchDepositionApi(
            CollectionNetworkClient().dio,
            // DioHelper.getDioClientMockoon(),
          ),
        );
    this.mmfslBranchListRepository = mmfslBranchListRepository ??
        MMFSLBranchListRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          mffslBranchListApi: MmfslBranchListApi(
            DioClient().dio,
          ),
        );
    this.userBankListRepository = userBankListRepository ??
        UserBankListRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          userBankListApi: UserBankListApi(
            CollectionNetworkClient().dio,
          ),
        );
    this.unDepositedPaymentsRepository = unDepositedPaymentsRepository ??
        UnDepositedPaymentsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          unDepositedPaymentsApi:
              UnDepositedPaymentsApi(CollectionNetworkClient().dio),
        );
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    this.userLocationDbDataSourceImpl =
        userLocationDbDataSourceImpl ?? UserLocationDbDataSourceImpl();
    systemStatusManager = systemStatusManagerImp ??
        SystemStatusManagerImpl(
            completeRequestList: [
              RestrictionType.gps,
              RestrictionType.autoTimeZone
            ],
            mandatoryRequestList: [
              RestrictionType.gps,
              RestrictionType.autoTimeZone
            ],
            carrierInfo: CarrierInfo(),
            connectivityHelper: ConnectivityHelperImpl(
                connectivity: Connectivity(),
                platformWrapper: SystemPlatformWrapper()),
            locationHelper: LocationHelperImpl(
                locationProvider: LocationProviderImpl(
                    geoLocatorWrapper: GeoLocatorWrapper())),
            dateTimeHelper: DateTimeHelperImpl(
                timeZoneProvider: DateTimeZoneProviderImpl(
                    platformWrapper: SystemPlatformWrapper(),
                    datetimeSettingWrapper: DatetimeSettingWrapper())));

    on<GetInitialDetailsEvent>(_getInitialDetails);
    on<SelectPlaceOfDepositEvent>(_selectPlaceOfDeposit);
    on<SearchBankBranchAndCode>(_searchBankBranchAndCode);
    on<SelectAcknowledgmentSlipEvent>(_selectAcknowledgmentSlip);
    on<SelectBankBranchAndCodeEvent>(_selectBankBranchAndCode);
    on<SubmitBankBranchDepositionEvent>(_onCheckAllDeniedRestriction);
    on<GetBankListMappedToUserEvent>(_getBankListMappedToUser);
    on<GetMMFSLBranchesEvent>(_getMMFSLBranches);
    on<ClearBankBranchAndCodeEvent>(_clearBankBranchAndCode);
    on<SelectBankAccountEvent>(_selectBankAccount);
    on<GetLocationDetailsEvent>(_getLocationDetails);
    on<AddBankBranchAckPisWidgetEvent>(_addBankBranchAckPisWidget);
    on<DeleteBankBranchAckPisWidgetEvent>(_deleteBankBranchAckPisWidget);
    on<DeleteServerImageEvent>(_deleteServerImage);
  }
  FutureOr<void> _onCheckAllDeniedRestriction(
      SubmitBankBranchDepositionEvent event,
      Emitter<BankBranchDepositionState> emit) async {
    await systemStatusManager.requestAllRestrictions();
    final deniedRestrictions =
        systemStatusManager.permanentlyDeniedMandatoryRestrictions();
    if (deniedRestrictions.isNotEmpty) {
      emit(state.copyWith(
        key: UniqueKey(),
        depositionState: BankBranchDepositionStateStatus.permissionCheck,
        restriction: deniedRestrictions,
      ));
    } else {
      await _submitBankBranchDeposition(event, emit);
    }
  }

  FutureOr<void> _selectPlaceOfDeposit(SelectPlaceOfDepositEvent event,
      Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity.placeOfDepositType = event.placeOfDepositType;
    if (event.placeOfDepositType == PlaceOfDepositType.bank) {
      bankBranchDepositionEntity.bankBranch = null;
      bankBranchDepositionEntity.bankBranchCode = null;
      bankBranchDepositionEntity.listAckPisEntity = [AckPisEntity()];
      if (bankBranchDepositionEntity.listBankDetails == null ||
          (bankBranchDepositionEntity.listBankDetails?.isEmpty ?? false)) {
        add(GetBankListMappedToUserEvent());
      }
    } else if (event.placeOfDepositType == PlaceOfDepositType.mmfslBranch) {
      bankBranchDepositionEntity.listAckPisEntity = [];
      // bankBranchDepositionEntity.selectedBankDetail = null;
      // bankBranchDepositionEntity.selectedAcknowledgmentSlipImage = null;
      if (bankBranchDepositionEntity.listMMFSLBranchDetailEntity == null ||
          (bankBranchDepositionEntity.listMMFSLBranchDetailEntity?.isEmpty ??
              false)) {
        add(GetMMFSLBranchesEvent());
      }
    }
    emit(state.copyWith(
      key: UniqueKey(),
      isSubmitEnable: _validateData(),
      isAddEnable: _enableAddButton(),
      depositionState: BankBranchDepositionStateStatus.loaded,
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _selectBankAccount(
      SelectBankAccountEvent event, Emitter<BankBranchDepositionState> emit) {
    if (event.selectedBankDetailEntity != null) {
      bankBranchDepositionEntity.selectedBankDetailEntity =
          event.selectedBankDetailEntity;
      emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: _validateData(),
        isAddEnable: _enableAddButton(),
        bankBranchDepositionEntity: bankBranchDepositionEntity,
      ));
    }
  }

  FutureOr<void> _searchBankBranchAndCode(SearchBankBranchAndCode event,
      Emitter<BankBranchDepositionState> emit) async {
    final searchStr = event.searchString.toLowerCase();
    final List<MMFSLBranchDetailEntity> searchedMMFSLBranches =
        listMMFSLBranchDetailEntity
            .where((e) =>
                e.name!.toLowerCase().contains(searchStr) ||
                e.code!.toLowerCase().contains(searchStr))
            .toList();
    bankBranchDepositionEntity.listMMFSLBranchDetailEntity =
        searchedMMFSLBranches;
    bankBranchDepositionEntity.listBankBranchAndCode = searchedMMFSLBranches
        .map((e) => "${e.name ?? ""} - ${e.code ?? ""}")
        .toList();
    emit(state.copyWith(
      key: UniqueKey(),
      depositionState: BankBranchDepositionStateStatus.loaded,
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _selectAcknowledgmentSlip(SelectAcknowledgmentSlipEvent event,
      Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity.listAckPisEntity[event.index]
        .selectedAckSlipImage = event.selectedAcknowledgmentSlipImage;
    bankBranchDepositionEntity.listAckPisEntity[event.index]
        .acknowledgementSlipName = event.acknowledgementSlipName;
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: _validateData(),
        isAddEnable: _enableAddButton(),
        depositionState: BankBranchDepositionStateStatus.loaded,
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  Future<FutureOr<void>> _getInitialDetails(GetInitialDetailsEvent event,
      Emitter<BankBranchDepositionState> emit) async {
    bankBranchDepositionEntity = event.bankBranchDepositionEntity;
    if (bankBranchDepositionEntity.paymentMode == kDD ||
        bankBranchDepositionEntity.paymentMode == kCheque.toUpperCase()) {
      bankBranchDepositionEntity.placeOfDepositType =
          PlaceOfDepositType.mmfslBranch;
    }

    final UserInfoEntity userInfoEntity =
        await userInfoRepository.getUserInfo();
    bankBranchDepositionEntity.executiveBranchCode = userInfoEntity.branchCode;

    emit(state.copyWith(
      key: UniqueKey(),
      isSubmitEnable: _validateData(),
      isAddEnable: _enableAddButton(),
      depositionState: BankBranchDepositionStateStatus.initial,
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _getLocationDetails(GetLocationDetailsEvent event,
      Emitter<BankBranchDepositionState> emit) async {
    CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        bankBranchDepositionEntity.latitude = "${position.latitude}";
        bankBranchDepositionEntity.longitude = "${position.longitude}";
      } else {
        handleLocationPermissionFailure(
            kLocationPermissionPermanentlyDenied, emit);
      }
    });
  }

  void handleLocationPermissionFailure(
      String message, Emitter<BankBranchDepositionState> emit) {
    emit(state.copyWith(
      key: UniqueKey(),
      errorMessage: message,
      depositionState: BankBranchDepositionStateStatus.failure,
    ));
  }

  FutureOr<void> _selectBankBranchAndCode(SelectBankBranchAndCodeEvent event,
      Emitter<BankBranchDepositionState> emit) {
    if (bankBranchDepositionEntity.listMMFSLBranchDetailEntity?.isEmpty ??
        true) {
      return false;
    }
    final mmfslBranchDetailEntity = bankBranchDepositionEntity
        .listMMFSLBranchDetailEntity![event.index ?? 0];
    bankBranchDepositionEntity.bankBranch = mmfslBranchDetailEntity.name;
    bankBranchDepositionEntity.bankBranchCode = mmfslBranchDetailEntity.code;
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: _validateData(),
        isAddEnable: _enableAddButton(),
        depositionState: BankBranchDepositionStateStatus.loaded,
        bankBranchDepositionEntity: bankBranchDepositionEntity));
  }

  bool _validateData() {
    if (bankBranchDepositionEntity.placeOfDepositType == null) {
      return false;
    } else if (bankBranchDepositionEntity.placeOfDepositType ==
        PlaceOfDepositType.mmfslBranch) {
      return true;
    } else if (bankBranchDepositionEntity.placeOfDepositType ==
        PlaceOfDepositType.bank) {
      if (bankBranchDepositionEntity.selectedBankDetailEntity == null) {
        return false;
      }
      if (bankBranchDepositionEntity.listAckPisEntity.isEmpty) {
        return false;
      }
      if (bankBranchDepositionEntity.listAckPisEntity.isNotEmpty) {
        final element = bankBranchDepositionEntity.listAckPisEntity.first;
        if (element.selectedAckSlipImage == null &&
            element.acknowledgementSlip == null) {
          return false;
        } else {
          return true;
        }
      }
      /*for (var element in bankBranchDepositionEntity.listAckPisEntity) {
        if (element.selectedAckSlipImage == null &&
            element.acknowledgementSlip == null) {
          return false;
        }
      }*/
    }
    return false;
  }

  bool _enableAddButton() {
    for (var element in bankBranchDepositionEntity.listAckPisEntity) {
      if (element.selectedAckSlipImage == null &&
          element.acknowledgementSlip == null) {
        return false;
      }
    }
    return true;
  }

  FutureOr<void> _submitBankBranchDeposition(
      SubmitBankBranchDepositionEvent event,
      Emitter<BankBranchDepositionState> emit) async {
    if (_validateData()) {
      emit(state.copyWith(
          depositionState: BankBranchDepositionStateStatus.loading));
      userLocationDbDataSourceImpl.storeUserLocationData(
          latitude:
              double.tryParse(bankBranchDepositionEntity.latitude ?? "0") ?? 0,
          longitude:
              double.tryParse(bankBranchDepositionEntity.longitude ?? "0") ?? 0,
          currentDate: DateTime.now());
      Result<BankBranchDepositionResponseModel> result =
          await bankBranchDepositionRepository
              .submitBankBranchDeposition(bankBranchDepositionEntity);
      if (result is Success<BankBranchDepositionResponseModel>) {
        //Calling unDepositedPayments Api and storing in DB
        await unDepositedPaymentsRepository.fetchUnDepositedPayments();
        emit(state.copyWith(
            key: UniqueKey(),
            depositionState:
                BankBranchDepositionStateStatus.submitDepositionSuccess));
      } else if (result is Fail) {
        emit(
          state.copyWith(
              key: UniqueKey(),
              depositionState: BankBranchDepositionStateStatus.failure,
              errorMessage: (result as Fail).errorMessage),
        );
      }
    } else {
      return;
    }
  }

  FutureOr<void> _getBankListMappedToUser(GetBankListMappedToUserEvent event,
      Emitter<BankBranchDepositionState> emit) async {
    emit(state.copyWith(
        depositionState: BankBranchDepositionStateStatus.loading));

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
        depositionState: BankBranchDepositionStateStatus.loaded,
        bankBranchDepositionEntity: bankBranchDepositionEntity,
      ));
    } else if (result is Fail) {
      emit(
        state.copyWith(
            key: UniqueKey(),
            depositionState: BankBranchDepositionStateStatus.failure,
            errorMessage: (result as Fail).errorMessage),
      );
    }
  }

  FutureOr<void> _getMMFSLBranches(GetMMFSLBranchesEvent event,
      Emitter<BankBranchDepositionState> emit) async {
    emit(state.copyWith(
      key: UniqueKey(),
      depositionState: BankBranchDepositionStateStatus.loaded,
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _clearBankBranchAndCode(ClearBankBranchAndCodeEvent event,
      Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity.bankBranch = "";
    bankBranchDepositionEntity.bankBranchCode = "";
    emit(state.copyWith(
      key: UniqueKey(),
      isSubmitEnable: _validateData(),
      isAddEnable: _enableAddButton(),
      depositionState: BankBranchDepositionStateStatus.loaded,
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _addBankBranchAckPisWidget(
      AddBankBranchAckPisWidgetEvent event,
      Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity.listAckPisEntity.add(AckPisEntity());
    emit(state.copyWith(
      key: UniqueKey(),
      isSubmitEnable: _validateData(),
      isAddEnable: _enableAddButton(),
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _deleteBankBranchAckPisWidget(
      DeleteBankBranchAckPisWidgetEvent event,
      Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity.listAckPisEntity.removeAt(event.index);
    emit(state.copyWith(
      key: UniqueKey(),
      isSubmitEnable: _validateData(),
      isAddEnable: _enableAddButton(),
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }

  FutureOr<void> _deleteServerImage(
      DeleteServerImageEvent event, Emitter<BankBranchDepositionState> emit) {
    bankBranchDepositionEntity
        .listAckPisEntity[event.index].acknowledgementSlip = null;
    bankBranchDepositionEntity
        .listAckPisEntity[event.index].acknowledgementSlipName = null;
    bankBranchDepositionEntity.listAckPisEntity[event.index].ackIndex = null;
    emit(state.copyWith(
      key: UniqueKey(),
      isSubmitEnable: _validateData(),
      isAddEnable: _enableAddButton(),
      bankBranchDepositionEntity: bankBranchDepositionEntity,
    ));
  }
}
