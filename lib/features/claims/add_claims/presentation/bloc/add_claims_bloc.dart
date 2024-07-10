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
    on<updatePurposeEvent>(_updatePurpose);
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
        claimsSubPurposeList: claimsSubPurposeList,
        modeOfTravelList: modeOfTravelList,
        visitPurposeList: visitPurposelList));
  }

  Future<void> _updateModeOfTravel(
      updateModeOfTravelEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.modeOfTravel = event.modeOfTravel;

    // _checkSubmitValid();
    emit(state.copyWith(addClaimsData: submitClaimsRequestModel));
  }

  Future<void> _updateVisitPurpose(
      updateVisitPurposeEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.visitPurpose = event.visitPurpose;

    // _checkSubmitValid();
    emit(state.copyWith(
        status: AddClaimsStateStatus.updateData,
        selectedVisitPurpose:
            event.visitPurpose, //to perfoem oprtional field on UI
        addClaimsData: submitClaimsRequestModel));
  }

  Future<void> _updatePurpose(
      updatePurposeEvent event, Emitter<AddClaimsPageState> emit) async {
    submitClaimsRequestModel?.purpose = event.purpose;
    // _getSubPurposeList(purpose: event.purpose);
    // _checkSubmitValid();
    claimsSubPurposeList.clear();
    emit(state.copyWith(
        status: AddClaimsStateStatus.updateData,
        claimsSubPurposeList: _getSubPurposeList(purpose: event.purpose),
        addClaimsData: submitClaimsRequestModel));
  }

  List<String> _getSubPurposeList({String? purpose}) {
    //perfrom operation to get the sublist for subpurpose model
    if (purpose == "PDD") {
      for (var element in ["subPurpose1", "subPurpose2", "subPurpose3"]) {
        claimsSubPurposeList.add(element);
      }
    } else {
      for (var element in ["subPurpose5", "subPurpose6", "subPurpose7"]) {
        claimsSubPurposeList.add(element);
      }
    }

    return claimsPurposeList;
  }

  // void _getSubPurposeList({String? purpose}) {
  //   //perfrom operation to get the sublist for subpurpose model
  //   for (var element in ["subPurpose1", "subPurpose2", "subPurpose3"]) {
  //     claimsSubPurposeList.add(element);
  //   }
  // }
}
