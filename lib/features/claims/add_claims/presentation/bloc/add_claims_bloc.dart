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
  final List<String> claimsPurposeList = [];
  final List<String> claimsSubPurposeList = [];
  final List<String> modeOfTravelList = [];
  final List<String> visitPurposelList = [];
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
    on<InitAddClaimsPageEvent>(_intiAddClaimsPage);
    on<updateModeOfTravelEvent>(_updateModeOfTravel);
    on<updateVisitPurposeEvent>(_updateVisitPurpose);
    on<updateSubPurposeEvent>(_updateSubPurpose);
    on<updatePurposeEvent>(_updatePurpose);
    on<updateApplicationIdEvent>(_updateApplicationId);
    on<updateCustomerNameEvent>(_updateCustomerName);
    on<SubmitClaimsEvent>(_onCheckAllDeniedRestriction);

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
  }

  FutureOr<void> _intiAddClaimsPage(
      InitAddClaimsPageEvent event, Emitter<AddClaimsPageState> emit) async {
    // emit(state.copyWith(
    //   status: AddClaimsStateStatus.loading,
    // ));

    _getAllRequiredDropDownList(emit);
  }

  Future<void> _getAllRequiredDropDownList(
      Emitter<AddClaimsPageState> emit) async {
    bool configurationDataResult =
        await claimsConfigMasterDataRepository.fetchClaimsConfigMasterData();
    if (configurationDataResult) {
      _getClaimsPurposeSubPurposeList();
    }
    // emit(state.copyWith(status: AddClaimsStateStatus.closePopup));

    for (var element in ["2 Wheels", "3 Wheels", "4 Wheels"]) {
      modeOfTravelList.add(element);
    }
    for (var element in ["Customer", "Other", "Primary"]) {
      visitPurposelList.add(element);
    }
    for (var element in ["PDD", "Field Investigation", "Enquiry"]) {
      claimsPurposeList.add(element);
    }
    emit(state.copyWith(status: AddClaimsStateStatus.closePopup));
    emit(state.copyWith(
        status: AddClaimsStateStatus.updateData,
        claimsPurposeList: [],
        modeOfTravelList: modeOfTravelList,
        claimsPurpoeSubpurposeList: _getClaimsPurposeSubPurposeList(),
        // visitPurposeList: widget.list.map((e) => e.name).toList()));
        visitPurposeList: []));
  }

  Future<void> _updateModeOfTravel(
      updateModeOfTravelEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.modeOfTravel = event.modeOfTravel;

    _checkSubmitButton(emit);
    // emit(state.copyWith(addClaimsData: submitClaimsRequestModel));
  }

  Future<void> _updateVisitPurpose(
      updateVisitPurposeEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.visitPurpose = event.visitPurpose;

    _checkSubmitButton(emit);
    emit(state.copyWith(
      status: AddClaimsStateStatus.updateData,
      selectedVisitPurpose:
          event.visitPurpose, //to perfoem oprtional field on UI
    ));
  }

  Future<void> _updatePurpose(
      updatePurposeEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.purpose = event.purpose;
    submitClaimsRequestModel?.subPurpose = null;

    _updateSubPurposeList(emit, event.index);
  }

  Future<void> _updateSubPurposeList(emit, int? selectedPurposePosition) async {
    // emit(state.copyWith(
    //   status: AddClaimsStateStatus.loading,
    // ));

    // claimsSubPurposeList.clear();

    // if (submitClaimsRequestModel?.purpose == "PDD") {
    //   for (var element in ["subPurpose1", "subPurpose2", "subPurpose3"]) {
    //     claimsSubPurposeList.add(element);
    //   }
    // } else {
    //   for (var element in ["subPurpose5", "subPurpose6", "subPurpose7"]) {
    //     claimsSubPurposeList.add(element);
    //   }
    // }
    _checkSubmitButton(emit);
    emit(state.copyWith(status: AddClaimsStateStatus.closePopup));
    emit(state.copyWith(
      status: AddClaimsStateStatus.updateData,
      selectedIssuePosition: selectedPurposePosition,
      claimsSubPurposeList: claimsSubPurposeList,
    ));
  }

  Future<void> _updateSubPurpose(
      updateSubPurposeEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.subPurpose = event.subPurpose;

    _checkSubmitButton(emit);
  }

  Future<void> _updateApplicationId(
      updateApplicationIdEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.applicationId = event.applicatioinID;
    emit(state.copyWith(status: AddClaimsStateStatus.success));

    _checkSubmitButton(emit);
  }

  Future<void> _updateCustomerName(
      updateCustomerNameEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.customerName = event.customerName;
    emit(state.copyWith(status: AddClaimsStateStatus.success));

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
            code: 0,
            name: e.value.trim(),
            children: e.children
                ?.map((e) => ClaimsPurposeSubPurposeMasterDataModel(
                    name: e.value.trim(), code: 0, children: [], value: 0))
                .toList(),
            value: 0))
        .toList();
  }

  // List<ClaimsTypeData> _getClaimsPurposeSubPurposeList() {
  //   return MasterConfig.masterClaimsDropdown.purpose
  //       .map((e) => ClaimsTypeData(
  //           code: 0,
  //           name: e.value.trim(),
  //           children: e.children
  //               ?.map((e) => ClaimsTypeData(
  //                   name: e.value.trim(), code: 0, children: [], value: 0))
  //               .toList(),
  //           value: 0))
  //       .toList();
  // }

  FutureOr<void> _submitUserClaims(Emitter<AddClaimsPageState> emit) async {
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
        status: AddClaimsStateStatus.updateData,
        onSubmitButton: onSubmitButtonFlag,
        addClaimsData: submitClaimsRequestModel));
  }
}
