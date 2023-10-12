import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/core/network/network_info.dart';
import 'package:fos_collection/features/accounts/data/datasource/local/account_listing_db_datasource.dart';
import 'package:fos_collection/features/accounts/data/datasource/remote/account_listing_datasource.dart';
import 'package:fos_collection/features/accounts/data/repository_imp/account_listing_repository_impl.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';
import 'package:fos_collection/features/accounts/domain/repositories/account_listing_repository.dart';
import 'package:meta/meta.dart';
part 'account_listing_event.dart';

part 'account_listing_state.dart';

class AccountListingBloc
    extends Bloc<AccountListingEvent, AccountListingState> {
  late AccountListingRepository accountListingRepository;

  AccountListingBloc(AccountListingRepository? accountListingRepo)
      : super(AccountListingInitial()) {
    accountListingRepository = accountListingRepo ??
        AccountListingRepositoryImpl(
          networkInfo: NetworkInfoImpl(
            internetAddressInfo: InternetAddressInfoImpl(),
            connectivity: Connectivity(),
            streamController: StreamController(),
          ),
          accountListingDataSource: AccountListingDataSourceImpl(),
          accountListingDbDataSource: AccountListingDbDataSourceImpl(),
        );
    on<GetAccountListingEvent>(_fetchAccountListing);
  }

  FutureOr<void> _fetchAccountListing(
      GetAccountListingEvent event, Emitter<AccountListingState> emit) async {
    var result = await accountListingRepository.fetchAccountListing();
    result.fold((failure) {
      emit(AccountListingErrorState(failure));
    }, (accounts) {
      if (accounts.isEmpty) {
        emit(AccountListingLoadedState(
            listAccounts: accounts, loadMore: false));
      } else {
        emit(AccountListingLoadedState(
            listAccounts: accounts, loadMore: false));
      }
    });
  }

}
