import "dart:async";

import "package:bloc/bloc.dart";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/master_config.dart";
import "../../../../data_sync/inbound/data/repository_impl/claims_config_master_data_respository_impl.dart";
import "../../../../data_sync/inbound/domain/repository/claims_config_master_data_repository.dart";
import "../../data/datasource/add_claims_api.dart";
import "../../data/model/claims_purpose_subpurpose_model.dart";
import "../../data/model/submit_claims_request_model.dart";
import "../../data/model/submit_claims_response_model.dart";
import "../../data/repository_impl/add_claims_repository_impl.dart";
import "../../domain/repositories/add_claims_repository.dart";

part "add_claims_event.dart";

part "add_claims_state.dart";

class AddClaimsBloc extends Bloc<AddClaimsEvent, AddClaimsPageState> {
  late AddClaimsRepository addClaimsRepository;
  // final List<String> claimsPurposeList = [];
  // final List<String> claimsSubPurposeList = [];
  // final List<String> modeOfTravelList = [];
  // final List<String> visitPurposelList = [];
  late ClaimsConfigMasterDataRepository claimsConfigMasterDataRepository;
  late SystemStatusManager systemStatusManager;
  SubmitClaimsRequest? submitClaimsRequestModel = SubmitClaimsRequest();

  AddClaimsBloc(
      {AddClaimsRepository? addClaimsRepository,
      ClaimsConfigMasterDataRepository? claimsConfigMasterDataRepository,
      SystemStatusManager? systemStatusManager})
      : super(AddClaimsPageState()) {
    this.addClaimsRepository = addClaimsRepository ??
        AddClaimsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          addClaimsApi: AddClaimsApi(CollectionNetworkClient().dio),
        );
    this.claimsConfigMasterDataRepository = claimsConfigMasterDataRepository ??
        ClaimsConfigMasterDataRepositoryImpl();

    this.systemStatusManager = systemStatusManager ??
        SystemStatusManagerImpl(
            completeRequestList: [
              RestrictionType.network,
              RestrictionType.airplane,
              RestrictionType.gps,
              RestrictionType.autoTimeZone
            ],
            mandatoryRequestList: [
              RestrictionType.network,
              RestrictionType.airplane,
              RestrictionType.gps,
              RestrictionType.autoTimeZone
            ],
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

    on<InitAddClaimsPageEvent>(_intiAddClaimsPage);
    on<updateModeOfTravelEvent>(_updateModeOfTravel);
    on<updateVisitPurposeEvent>(_updateVisitPurpose);
    on<updateSubPurposeEvent>(_updateSubPurpose);
    on<updatePurposeEvent>(_updatePurpose);
    on<updateApplicationIdEvent>(_updateApplicationId);
    on<updateCustomerNameEvent>(_updateCustomerName);
    on<SubmitClaimsEvent>(_onCheckAllDeniedRestriction);
  }

  FutureOr<void> _intiAddClaimsPage(
      InitAddClaimsPageEvent event, Emitter<AddClaimsPageState> emit) async {
    // emit(state.copyWith(
    //   status: AddClaimsStateStatus.loading,
    // ));

    _getAllRequiredDropDownListAndData(emit);
  }

  Future<void> _getAllRequiredDropDownListAndData(
      Emitter<AddClaimsPageState> emit) async {
    bool configurationDataResult =
        await claimsConfigMasterDataRepository.fetchClaimsConfigMasterData();
    if (configurationDataResult) {
      emit(state.copyWith(
          status: AddClaimsStateStatus.closePopup)); //check the placing
      emit(state.copyWith(
          status: AddClaimsStateStatus.success,
          modeOfTravelList: MasterConfig.masterClaimsDropdown.modeOfTravel,
          visitPurposeList: MasterConfig.masterClaimsDropdown.visitPurpose,
          claimsPurpoeSubpurposeList: _getClaimsPurposeSubPurposeList()));
    } else {
      //facing some technical isseu mesge;
    }
  }

  Future<void> _updateModeOfTravel(
      updateModeOfTravelEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.modeOfTravel = event.modeOfTravel;

    _checkSubmitButton(emit);
  }

  Future<void> _updateVisitPurpose(
      updateVisitPurposeEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.visitPurpose = event.visitPurpose;

    _checkSubmitButton(emit);
    emit(state.copyWith(
      status: AddClaimsStateStatus.success,
      selectedVisitPurpose: event.visitPurpose,
    ));
  }

  Future<void> _updateApplicationId(
      updateApplicationIdEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.applicationId = event.applicatioinID;

    _checkSubmitButton(emit);
  }

  Future<void> _updateCustomerName(
      updateCustomerNameEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.customerName = event.customerName;

    _checkSubmitButton(emit);
  }

  Future<void> _updatePurpose(
      updatePurposeEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.purpose = event.purpose;
    submitClaimsRequestModel?.purposeCode =
        state.claimsPurpoeSubpurposeList?[event.index].code;
    submitClaimsRequestModel?.subPurpose = null;

    _updateSubPurposeList(emit, event.index);
  }

  Future<void> _updateSubPurposeList(emit, int? selectedPurposePosition) async {
    _checkSubmitButton(emit);

    emit(state.copyWith(status: AddClaimsStateStatus.closePopup));
    emit(state.copyWith(
      status: AddClaimsStateStatus.success,
      selectedIssuePosition: selectedPurposePosition,
    ));
  }

  Future<void> _updateSubPurpose(
      updateSubPurposeEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.subPurpose = event.subPurpose;
    submitClaimsRequestModel?.subPurposeCode = state
        .claimsPurpoeSubpurposeList?[state.selectedIssuePosition ?? 0]
        .children?[event.index]
        .code;
    _checkSubmitButton(emit);
  }

  bool _checkNullEmptyValue(String? value) {
    if (value == "" || value == null) {
      return true;
    }
    return false;
  }

  List<ClaimsPurposeSubPurposeMasterDataModel>
      _getClaimsPurposeSubPurposeList() {
    return MasterConfig.masterClaimsDropdown.purpose
        .map((e) => ClaimsPurposeSubPurposeMasterDataModel(
            code: e.code ?? "0",
            name: e.value.trim(),
            children: e.children
                ?.map((e) => ClaimsPurposeSubPurposeMasterDataModel(
                    name: e.value.trim(),
                    code: e.code ?? "",
                    children: [],
                    value: 0))
                .toList(),
            value: 0))
        .toList();
  }

//check if visit purpose is other then clear the name and applicantID
  FutureOr<void> _submitUserClaims(Emitter<AddClaimsPageState> emit) async {
    emit(state.copyWith(
        status: AddClaimsStateStatus.success,
        addClaimsData: submitClaimsRequestModel));
    // emit(state.copyWith(
    //   status: AddClaimsStateStatus.loading,
    // ));
    //API CALL
    // final Result<SubmitClaimsResponseModel> result =
    //     await addClaimsRepository.addUserClaimsData(
    //         submitClaimsRequestModel:
    //             submitClaimsRequestModel ?? SubmitClaimsRequest());
    // if (result is Success<SubmitClaimsResponseModel>) {
    //   emit(state.copyWith(status: AddClaimsStateStatus.claimsUpdated));
    //   emit(state.copyWith(
    //       addClaimsData: submitClaimsRequestModel,
    //       status: AddClaimsStateStatus.success));
    // } else {
    //   emit(state.copyWith(
    //       status: AddClaimsStateStatus.failure,
    //       addClaimsData: submitClaimsRequestModel));
    // }
  }

  FutureOr<void> _onCheckAllDeniedRestriction(
      SubmitClaimsEvent event, Emitter<AddClaimsPageState> emit) async {
    await systemStatusManager.requestAllRestrictions();
    final deniedRestrictions =
        systemStatusManager.permanentlyDeniedMandatoryRestrictions();
    if (deniedRestrictions.isNotEmpty) {
      emit(state.copyWith(
        key: UniqueKey(),
        restriction: deniedRestrictions,
      ));
    } else {
      await _getUserLatLong();
      await _submitUserClaims(emit);
    }
  }

  // FutureOr<void> _getPurposeAndSubPurposeSelectedCode() async {
  //   submitClaimsRequestModel?.purposeCode = state
  //       .claimsPurpoeSubpurposeList?[state.selectedIssuePosition ?? 0].code;

  //   submitClaimsRequestModel?.purposeCode = state
  //       .claimsPurpoeSubpurposeList?[state.selectedIssuePosition ?? 0]
  //       .children?[0]
  //       .code;

  //   // var subPurposeCode = state.claimsPurpoeSubpurposeList?.map((e) {
  //   //   return e.children?.map((e) {
  //   //     if (e.name == state.addClaimsData?.subPurpose) {
  //   //       return e.code;
  //   //     }
  //   //   });
  //   // }).first;
  //   // submitClaimsRequestModel?.subPurposeCode = (subPurposeCode).toString();
  // }

  FutureOr<void> _getUserLatLong() async {
    await CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        submitClaimsRequestModel?.latitude = (position.latitude).toString();
        submitClaimsRequestModel?.longitude = (position.longitude).toString();
      }
    });
  }

  void _checkSubmitButton(Emitter<AddClaimsPageState> emit) {
    late bool onSubmitButtonFlag = false;
    if ((submitClaimsRequestModel?.modeOfTravel?.isNotEmpty ?? false) &&
        (submitClaimsRequestModel?.visitPurpose?.isNotEmpty ?? false) &&
        (submitClaimsRequestModel?.purpose?.isNotEmpty ?? false) &&
        (submitClaimsRequestModel?.subPurpose?.isNotEmpty ?? false)) {
      onSubmitButtonFlag = true;
      if (submitClaimsRequestModel?.visitPurpose == ClaimsConstants.kCustomer) {
        if (_checkNullEmptyValue(submitClaimsRequestModel?.applicationId) ||
            _checkNullEmptyValue(submitClaimsRequestModel?.customerName)) {
          onSubmitButtonFlag = false;
        }
      }
    } else {
      onSubmitButtonFlag = false;
    }

    emit(state.copyWith(
        status: AddClaimsStateStatus.success,
        onSubmitButton: onSubmitButtonFlag,
        addClaimsData: submitClaimsRequestModel));
  }
}
