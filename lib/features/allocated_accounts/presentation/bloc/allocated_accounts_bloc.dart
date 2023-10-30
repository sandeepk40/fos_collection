import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:bloc/bloc.dart';
import 'package:fos_collection/core/error/collection_exception.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart';
import 'package:fos_collection/features/allocated_accounts/data/repository_imp/allocated_accounts_repository_impl.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import 'package:network/repository/models/result.dart';
import 'package:network/utils/connectivity_info.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_accounts_request_model.dart';

import '../../domain/entities/main_filter_category_entity.dart';

part 'allocated_accounts_event.dart';

part 'allocated_accounts_state.dart';

class AllocatedAccountsBloc
    extends Bloc<AllocatedAccountsEvent, AllocatedAccountsState> {
  late AllocatedAccountsRepository accountListingRepository;

  int currentPage = 1;
  int _totalAllocatedAccounts = 0;
  bool isApiCall = false;
  List<AllocatedAccountEntity> listAccounts = [];
  AllocatedAccountsReqEntity? accountsReqEntity ;

  AllocatedAccountsBloc([AllocatedAccountsRepository? accountListingRepo])
      : super(AllocatedAccountsInitialState()) {
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi: AllocatedAccountApi(DioClient().dio));
    on<GetAllocatedAccountsEvent>(_fetchAccountListing);
    on<ResetAllocatedAccountListEvent>(_resetAccountListing);
  }

  FutureOr<void> _resetAccountListing(ResetAllocatedAccountListEvent event,
      Emitter<AllocatedAccountsState> emit) async {
    resetAllocatedAccountList();
  }

  bool shouldMakeAPICall() {
    return currentPage == 1 || listAccounts.length < _totalAllocatedAccounts;
  }

  FutureOr<void> _fetchAccountListing(GetAllocatedAccountsEvent event,
      Emitter<AllocatedAccountsState> emit) async {
    bool isInitial = currentPage == 1;
    //TODO: Not call the api again if it is already calling
    if (isApiCall) {
      return;
    }

    if (shouldMakeAPICall()) {
      isApiCall = true;
      isInitial
          ? emit(AllocatedAccountsInitialState())
          : emit(AllocatedAccountsLoadedState(
              listAccounts: listAccounts,
              loadMore: true,
              totalAllocatedAccounts: _totalAllocatedAccounts));
      accountsReqEntity == null ? event.accountListingReqModel != null ? event.accountListingReqModel : AllocatedAccountsReqEntity() : accountsReqEntity;
      accountsReqEntity?.pageNumber = currentPage;
      accountsReqEntity?.pageSize = 10;

      final Result<AllocatedAccountDataEntity> result =
          await accountListingRepository.fetchAllocatedAccounts(
              accountListingReqModel: accountsReqEntity);
      if (result is Success<AllocatedAccountDataEntity>) {
        handleAllocatedAccountsSuccess(emit, result.data);
      } else if (result is Fail) {
        handleAllocatedAccountsFailure(emit, result as Fail);
      }
    }
  }

  void handleAllocatedAccountsSuccess(Emitter<AllocatedAccountsState> emit,
      AllocatedAccountDataEntity accounts) {
    isApiCall = false;
    _totalAllocatedAccounts = accounts.totalCount ?? 0;
    if (accounts.allocatedAccounts.isEmpty) {
      emit(AllocatedAccountsLoadedState(
          listAccounts: listAccounts,
          loadMore: false,
          totalAllocatedAccounts: _totalAllocatedAccounts));
    } else {
      currentPage++;
      listAccounts.addAll(accounts.allocatedAccounts);
      emit(AllocatedAccountsLoadedState(
          listAccounts: listAccounts,
          loadMore: false,
          totalAllocatedAccounts: _totalAllocatedAccounts));
    }
  }

  void handleAllocatedAccountsFailure(
      Emitter<AllocatedAccountsState> emit, Fail failure) {
    isApiCall = false;
    emit(AllocatedAccountsErrorState(failure.errorMessage ?? ""));
  }

  resetAllocatedAccountList() {
    listAccounts = [];
    currentPage = 1;
    _totalAllocatedAccounts = 0;
    isApiCall = false;
    accountsReqEntity = null;
  }
}
