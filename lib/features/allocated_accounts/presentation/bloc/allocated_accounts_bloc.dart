import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:bloc/bloc.dart';
import 'package:fos_collection/core/error/collection_exception.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_accounts_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/repository_imp/allocated_accounts_repository_impl.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart';
import 'package:meta/meta.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import 'package:network/utils/connectivity_info.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_accounts_request_model.dart';

import '../../domain/entities/main_filter_category_entity.dart';

part 'allocated_accounts_event.dart';
part 'allocated_accounts_state.dart';

class AllocatedAccountsBloc
    extends Bloc<AllocatedAccountsEvent, AllocatedAccountsState> {
  late AllocatedAccountsRepository accountListingRepository;

  int _currentPage = 1;
  bool isApiCall = false;
  bool isLastPage = false;
  List<AllocatedAccountEntity> listAccounts = [];

  AllocatedAccountsBloc([AllocatedAccountsRepository? accountListingRepo])
      : super(AllocatedAccountsInitialState()) {
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          accountListingDataSource: AllocatedAccountsDataSourceImpl(DioClient().dio),
          accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
        );
    on<GetAllocatedAccountsEvent>(_fetchAccountListing);
  }

  FutureOr<void> _fetchAccountListing(
      GetAllocatedAccountsEvent event, Emitter<AllocatedAccountsState> emit) async {
    bool isInitial = _currentPage == 1;
    isApiCall = true;
    isInitial
        ? emit(AllocatedAccountsInitialState())
        : emit(AllocatedAccountsLoadedState(
            listAccounts: listAccounts, loadMore: true));

    var result = await accountListingRepository.fetchAccountListing(accountListingReqModel: null);
    result.fold((failure) {
      isApiCall = false;
      emit(AccountListingErrorState(failure));
    }, (accounts) {
      isApiCall = false;
      if (accounts.isEmpty) {
        isLastPage = true;
        emit(AllocatedAccountsLoadedState(
            listAccounts: listAccounts, loadMore: false));
      } else {
        _currentPage++;
        listAccounts.addAll(accounts);
        emit(AllocatedAccountsLoadedState(
            listAccounts: listAccounts, loadMore: false));
      }
    });
  }
}
