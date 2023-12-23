import 'dart:async';
import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../network/network_service.dart";
import "../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../data/repository_impl/hpa_search_repository_impl.dart";
import "../../domain/entities/hpa_search_entity.dart";
import "../../domain/entities/hpa_search_request_entity.dart";
import "../../domain/repositories/hpa_search_repository.dart";

part 'hpa_search_event.dart';

part 'hpa_search_state.dart';

class HpaSearchBloc extends Bloc<HpaSearchEvent, HpaSearchDataState> {
  late AllocatedAccountsRepository allocatedAccountsRepository;

  HpaSearchBloc({
    AllocatedAccountsRepository? allocatedAccountsRepository,
  }) : super(HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.intial)) {
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));

    on<HpaNumberSearchEvent>(_onSearchHpaNumber);
  }

  FutureOr<void> _onSearchHpaNumber(
      HpaNumberSearchEvent event, Emitter<HpaSearchDataState> emit) async {
    event.allocatedAccountsReqEntity?.pageNumber = 1;
    event.allocatedAccountsReqEntity?.pageSize = kPageSize;
    emit(HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.loading));
    final Result<AllocatedAccountDataEntity> result =
        await allocatedAccountsRepository
            .fetchAllocatedAccounts(event.allocatedAccountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      handleSearchSuccess(emit, result.data,
          event.allocatedAccountsReqEntity?.searchText ?? "");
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
      AllocatedAccountDataEntity accEntity, String searchedHpaNumber) {
    if (accEntity.allocatedAccounts.isNotEmpty) {
      emit(HpaSearchDataState(
          hpaSearchStatus: HpaSearchStatus.loaded,
          noRecordFound: false,
          allocatedAccountEntity: accEntity.allocatedAccounts.first));
    } else {
      emit(HpaSearchDataState(
          hpaSearchStatus: HpaSearchStatus.loaded,
          noRecordFound: true,
          searchedHpaNumber: searchedHpaNumber));
    }
  }
}
