import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../data/datasource/add_claims_api.dart";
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

  AddClaimsBloc({AddClaimsRepository? addClaimsRepository})
      : super(AddClaimsPageState()) {
    repository = addClaimsRepository ??
        AddClaimsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            addClaimsApi: AddClaimsApi(CollectionNetworkClient().dio));

    on<InitAddClaimsPageEvent>(_intiAddClaimsPage);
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
    for (var element in ["PDD", "Field Investigation", "Enquiry"]) {
      modeOfTravelList.add(element);
    }
    for (var element in ["PDD", "Field Investigation", "Enquiry"]) {
      visitPurposelList.add(element);
    }
    for (var element in ["PDD", "Field Investigation", "Enquiry"]) {
      claimsPurposeList.add(element);
    }
    emit(state.copyWith(
        status: AddClaimsStateStatus.success,
        claimsPurposeList: claimsPurposeList,
        claimsSubPurposeList: claimsSubPurposeList,
        modeOfTravelList: modeOfTravelList,
        visitPurposeList: visitPurposelList));
  }
}
