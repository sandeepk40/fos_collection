import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../data/datasource/add_claims_api.dart";
import "../../data/model/submit_claims_request_model.dart";
import "../../data/repository_impl/add_claims_repository_impl.dart";
import "../../domain/repositories/add_claims_repository.dart";

part "add_claims_event.dart";

part "add_claims_state.dart";

class AddClaimsBloc extends Bloc<AddClaimsEvent, AddClaimsPageState> {
  late AddClaimsRepository repository;
  final List<String> claimsPurposeList = [];
  final List<String> claimsSubPurposeList = [];
  final List<String> modeOfTravelList = [];
  final List<String> visitPurposelList = [];
  SubmitClaimsRequest? submitClaimsRequestModel = SubmitClaimsRequest();

  AddClaimsBloc({AddClaimsRepository? addClaimsRepository})
      : super(AddClaimsPageState()) {
    repository = addClaimsRepository ??
        AddClaimsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            addClaimsApi: AddClaimsApi(CollectionNetworkClient().dio));

    on<InitAddClaimsPageEvent>(_intiAddClaimsPage);
    on<updateModeOfTravelEvent>(_updateModeOfTravel);
    on<updateVisitPurposeEvent>(_updateVisitPurpose);
    on<updateSubPurposeEvent>(_updateSubPurpose);
    on<updatePurposeEvent>(_updatePurpose);
    on<updateApplicationIdEvent>(_updateApplicationId);
    on<updateCustomerNameEvent>(_updateCustomerName);

    on<SubmitClaimsEvent>(_submitClaims);
  }

  FutureOr<void> _submitClaims(
      SubmitClaimsEvent event, Emitter<AddClaimsPageState> emit) async {
    emit(state.copyWith(
      status: AddClaimsStateStatus.claimsUpdated,
    ));
  }

  FutureOr<void> _intiAddClaimsPage(
      InitAddClaimsPageEvent event, Emitter<AddClaimsPageState> emit) async {
    emit(state.copyWith(
      status: AddClaimsStateStatus.loading,
    ));

    _getAllRequiredDropDownList(emit);
  }

  Future<void> _getAllRequiredDropDownList(
      Emitter<AddClaimsPageState> emit) async {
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
        claimsPurposeList: claimsPurposeList,
        modeOfTravelList: modeOfTravelList,
        visitPurposeList: visitPurposelList));
  }

  Future<void> _updateModeOfTravel(
      updateModeOfTravelEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.modeOfTravel = event.modeOfTravel;

    _checkSubmitButton(emit);
    emit(state.copyWith(addClaimsData: submitClaimsRequestModel));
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

    _updateSubPurposeList(emit);
  }

  Future<void> _updateSubPurposeList(emit) async {
    emit(state.copyWith(
      status: AddClaimsStateStatus.loading,
    ));

    claimsSubPurposeList.clear();

    if (submitClaimsRequestModel?.purpose == "PDD") {
      for (var element in ["subPurpose1", "subPurpose2", "subPurpose3"]) {
        claimsSubPurposeList.add(element);
      }
    } else {
      for (var element in ["subPurpose5", "subPurpose6", "subPurpose7"]) {
        claimsSubPurposeList.add(element);
      }
    }
    _checkSubmitButton(emit);
    emit(state.copyWith(status: AddClaimsStateStatus.closePopup));
    emit(state.copyWith(
      status: AddClaimsStateStatus.updateData,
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

  void _checkSubmitButton(Emitter<AddClaimsPageState> emit) {
    late bool onSubmitButtonFlag = false;
    if ((submitClaimsRequestModel?.modeOfTravel?.isNotEmpty ?? false) &&
        (submitClaimsRequestModel?.visitPurpose?.isNotEmpty ?? false) &&
        (submitClaimsRequestModel?.purpose?.isNotEmpty ?? false) &&
        (submitClaimsRequestModel?.subPurpose?.isNotEmpty ?? false)) {
      onSubmitButtonFlag = true;
      if (submitClaimsRequestModel?.visitPurpose == "Customer") {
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
