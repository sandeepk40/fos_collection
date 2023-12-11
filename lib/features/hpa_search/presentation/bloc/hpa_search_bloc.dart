import 'dart:async';
import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../network/network_service.dart";
import "../../../allocated_accounts/data/datasource/remote/allocated_account_api.dart";
import "../../data/repository_impl/hpa_search_repository_impl.dart";
import "../../domain/entities/hpa_search_entity.dart";
import "../../domain/entities/hpa_search_request_entity.dart";
import "../../domain/repositories/hpa_search_repository.dart";

part 'hpa_search_event.dart';

part 'hpa_search_state.dart';

class HpaSearchBloc extends Bloc<HpaSearchEvent, HpaSearchDataState> {
  late HpaSearchRepository hpaSearchRepository;

  HpaSearchBloc({
    HpaSearchRepository? hpaSearchRepository,
  }) : super(HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.intial)) {
    this.hpaSearchRepository = hpaSearchRepository ??
        HpaSearchRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));

    on<HpaNumberSearchEvent>(_onSearchHpaNumber);
  }

  FutureOr<void> _onSearchHpaNumber(
      HpaNumberSearchEvent event, Emitter<HpaSearchDataState> emit) async {
    event.hpaSearchRequesttEntity?.pageNumber = 1;
    event.hpaSearchRequesttEntity?.pageSize = kPageSize;
    emit(HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.loading));
    final Result<HpaSearchEntity> result = await hpaSearchRepository
        .searchHpaNumberAccount(event.hpaSearchRequesttEntity);
    if (result is Success<HpaSearchEntity>) {
      handleSearchSuccess(
          emit, result.data, event.hpaSearchRequesttEntity?.searchText ?? "");
    } else if (result is Fail) {
      handleSearchFailure(emit, result as Fail);
    }
  }

  void handleSearchFailure(Emitter<HpaSearchDataState> emit, Fail failure) {
    emit(HpaSearchDataState(
      hpaSearchStatus: HpaSearchStatus.loaded,
      noRecordFound: false,
      showMessage: failure.errorMessage,
    ));
  }

  void handleSearchSuccess(Emitter<HpaSearchDataState> emit,
      HpaSearchEntity accEntity, String searchedHpaNumber) {
    if (accEntity.allocatedAccounts.isNotEmpty) {
      emit(HpaSearchDataState(
          hpaSearchStatus: HpaSearchStatus.loaded,
          noRecordFound: false,
          hpaSearchAccountEntity: accEntity.allocatedAccounts.first));
    } else {
      emit(HpaSearchDataState(
          hpaSearchStatus: HpaSearchStatus.loaded,
          noRecordFound: true,
          searchedHpaNumber: searchedHpaNumber));
    }
  }
}
