import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/core/network/network_info.dart';
import 'package:fos_collection/features/account_details/data/datasource/remote/account_details_datasource.dart';
import 'package:fos_collection/features/account_details/data/repository_imp/account_details_repository_impl.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/repositories/account_details_repository.dart';
import 'package:meta/meta.dart';

import '../../data/model/account_details_request_model.dart';

part 'account_details_event.dart';
part 'account_details_state.dart';

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsState> {
  AccountDetailsEntity? accountDetailsEntity;
  late AccountDetailsRepository accountDetailsRepository;

  AccountDetailsBloc(AccountDetailsRepository? accountDetailsRepo)
      : super(AccountDetailsInitialState()) {
    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
          networkInfo: NetworkInfoImpl(
            internetAddressInfo: InternetAddressInfoImpl(),
            connectivity: Connectivity(),
            streamController: StreamController(),
          ),
          accountDetailsDataSource: AccountDetailsDataSourceImpl(),
        );
    on<GetAccountDetailsEvent>(_getAccountDetails);
  }

  FutureOr<void> _getAccountDetails(
      GetAccountDetailsEvent event, Emitter<AccountDetailsState> emit) async {
    emit(AccountDetailsInitialState());
    var result = await accountDetailsRepository.fetchAccountDetails(
        accountDetailsRequestModel: event.accountDetailsRequestModel);
    result.fold((failure) {
      emit(AccountDetailsFailedState(failure));
    }, (accountData) {
      emit(AccountDetailsCompletedState(accountDetailsEntity: accountData));
    });
  }
}
