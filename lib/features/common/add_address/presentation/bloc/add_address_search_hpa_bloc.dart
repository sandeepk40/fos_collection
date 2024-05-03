import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:flutter/material.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../network/network_service.dart";
import "../../../account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../account/data/datasource/remote/allocated_account_api.dart";
import "../../../account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../account/domain/entities/allocated_account_entity.dart";
import "../../../account/domain/entities/allocated_account_request_entity.dart";
import "../../../account/domain/repositories/allocated_accounts_repository.dart";
import "../../../user/data/repository_impl/user_info_repository_impl.dart";
import "../../../user/domain/entities/user_info_entity.dart";
import "../../../user/domain/repository/user_info_repository.dart";

part 'add_address_search_hpa_event.dart';

part 'add_address_search_hpa_state.dart';

class AddAddressSearchHpaBloc
    extends Bloc<AddAddressSearchHpaEvent, AddAddressSearchDataState> {
  late AllocatedAccountsRepository allocatedAccountsRepository;
  late UserInfoRepository userInfoRepository;
  int counter = 0;

  AddAddressSearchHpaBloc({
    AllocatedAccountsRepository? allocatedAccountsRepository,
    UserInfoRepository? userInfoRepository,
  }) : super(AddAddressSearchDataState(
            hpaSearchStatus: AddAddressSearchStatus.initial)) {
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    on<HpaNumberSearchEvent>(_onSearchHpaNumber);
  }

  int uniqueStateCounter() {
    counter = counter + 1;
    return counter;
  }

  FutureOr<void> _onSearchHpaNumber(HpaNumberSearchEvent event,
      Emitter<AddAddressSearchDataState> emit) async {
    final userInfoEntity = await userInfoRepository.getUserInfo();

    event.allocatedAccountsReqEntity?.pageNumber = 1;
    event.allocatedAccountsReqEntity?.pageSize = kPageSize;
    event.allocatedAccountsReqEntity?.globalSearch = true;
    emit(AddAddressSearchDataState(
      hpaSearchStatus: AddAddressSearchStatus.loading,
      stateCounter: uniqueStateCounter(),
    ));
    final Result<AllocatedAccountDataEntity> result =
        await allocatedAccountsRepository
            .fetchAllocatedAccounts(event.allocatedAccountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      _handleSearchSuccess(emit, result.data,
          event.allocatedAccountsReqEntity?.searchText ?? "", userInfoEntity);
    } else if (result is Fail) {
      _handleSearchFailure(emit, result as Fail, userInfoEntity);
    }
  }

  void _handleSearchFailure(Emitter<AddAddressSearchDataState> emit,
      Fail failure, UserInfoEntity? userInfoEntity) {
    emit(AddAddressSearchDataState(
      stateCounter: uniqueStateCounter(),
      hpaSearchStatus: AddAddressSearchStatus.loaded,
      noRecordFound: false,
      showMessage: failure.errorMessage,
      userInfoEntity: userInfoEntity,
    ));
  }

  void _handleSearchSuccess(
      Emitter<AddAddressSearchDataState> emit,
      AllocatedAccountDataEntity accEntity,
      String searchedHpaNumber,
      UserInfoEntity? userInfoEntity) {
    if (accEntity.allocatedAccounts.isNotEmpty) {
      emit(AddAddressSearchDataState(
          stateCounter: uniqueStateCounter(),
          hpaSearchStatus: AddAddressSearchStatus.loaded,
          noRecordFound: false,
          allocatedAccountEntity: accEntity.allocatedAccounts.first,
          userInfoEntity: userInfoEntity,
          searchedHpaNumber: searchedHpaNumber));
    } else {
      emit(AddAddressSearchDataState(
        stateCounter: uniqueStateCounter(),
        hpaSearchStatus: AddAddressSearchStatus.loaded,
        noRecordFound: true,
        searchedHpaNumber: searchedHpaNumber,
        userInfoEntity: userInfoEntity,
      ));
    }
  }
}
