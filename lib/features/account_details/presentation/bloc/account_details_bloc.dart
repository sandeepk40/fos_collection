import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/core/network/network_info.dart';
import 'package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart';
import 'package:fos_collection/features/account_details/data/repository_imp/account_details_repository_impl.dart';
import 'package:fos_collection/features/account_details/domain/entities/accordion_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/repositories/account_details_repository.dart';
import 'package:meta/meta.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import 'package:network/repository/models/result.dart';

import '../../data/model/account_details_request_model.dart';

part 'account_details_event.dart';
part 'account_details_state.dart';

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsState> {
  AccountDetailsEntity? accountDetailsEntity;
  late AccountDetailsRepository accountDetailsRepository;

  AccountDetailsBloc([AccountDetailsRepository? accountDetailsRepo])
      : super(AccountDetailsInitialState()) {
    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkInfoImpl(
              internetAddressInfo: InternetAddressInfoImpl(),
              connectivity: Connectivity(),
              streamController: StreamController(),
            ),
            accountDetailsApi: AccountDetailsApi(DioClient().dio));
    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
  }

  FutureOr<void> _getAccountDetails(
      GetAccountDetailsEvent event, Emitter<AccountDetailsState> emit) async {
    emit(AccountDetailsInitialState());
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel: event.accountDetailsRequestModel);
    if (result is Success<AccountDetailsEntity>) {
      handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      handleAccountDetailsFailure(emit, result as Fail);
    }
  }

  void _onExpansionChanged(
      AccountAccordionExpandEvent event, Emitter<AccountDetailsState> emit) {
    List<AccordionEntity> accordions = [];
    accordions.addAll(accountDetailsEntity?.accordionsEntity ?? []);
    accordions[event.accordionIndex].isExpanded = event.isExpanded;
    accountDetailsEntity =
        accountDetailsEntity?.copyWith(accordionsEntity: accordions);
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity!));
  }

  void handleAccountDetailsFailure(
      Emitter<AccountDetailsState> emit, Fail failure) {
    emit(AccountDetailsFailedState(failure.errorMessage ?? ""));
  }

  void handleAccountDetailsSuccess(
      Emitter<AccountDetailsState> emit, AccountDetailsEntity entity) {
    var customerDetailsEntity = entity.customerDetailsEntity;
    customerDetailsEntity = customerDetailsEntity?.copyWith(
        contactActionItemModelList: customerDetailsEntity.getContactActionItems(
            isOffline: entity.isOffline ?? false));
    entity = entity.copyWith(
        customerDetailsEntity: customerDetailsEntity,
        accordionsEntity: entity.getAccordions(),
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs());
    accountDetailsEntity = entity;
    emit(AccountDetailsCompletedState(accountDetailsEntity: entity));
  }
}
