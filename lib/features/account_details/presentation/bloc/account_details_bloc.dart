import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "../../../../core/constants/app_strings.dart";
import "../../data/model/online_call_response_model.dart";
import "../../data/datasource/remote/account_details_api.dart";
import "../../data/model/account_details_request_model.dart";
import "../../data/model/online_call_request_model.dart";
import "../../data/repository_imp/account_details_repository_impl.dart";
import "../../domain/entities/accordion_entity.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/repositories/account_details_repository.dart";
import "../../../../network/network_service.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

part "account_details_event.dart";

part "account_details_state.dart";

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsState> {
  AccountDetailsEntity? accountDetailsEntity;
  late AccountDetailsRepository accountDetailsRepository;

  AccountDetailsBloc([AccountDetailsRepository? accountDetailsRepo])
      : super(AccountDetailsInitialState()) {
    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
    on<onlineCallClickEvent>(_onlineCallClick);
    on<noContactDetailsPresent>(_noContactDetailsPresent);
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

  FutureOr<void> _onlineCallClick(
      onlineCallClickEvent event, Emitter<AccountDetailsState> emit) async {
    final OnlineCallRequestModel requestModel = OnlineCallRequestModel(
    k_number: event.agentNumber.length == 10 ? "+91${event.agentNumber}" : event.agentNumber,
    agent_number: event.agentNumber.length == 10 ? "+91${event.agentNumber}" : event.agentNumber,
    caller_id: event.agentNumber.length == 10 ? "+91${event.agentNumber}" : event.agentNumber,
    customer_number: event.customerNumber.length == 10 ? "+91${event.customerNumber}" : event.customerNumber,
    );
    final OnlineCallResponseModel result =
        await accountDetailsRepository.requestOnlineCall(
            onlineCallRequestModel: requestModel);
    if (result.status?.toLowerCase() != error) {
      emit(AccountDetailsOnlineCallSuccessState(
          onlineCallResponseModel: result));
      emit(AccountDetailsCompletedState(
          accountDetailsEntity:
              accountDetailsEntity ?? AccountDetailsEntity()));
    } else {
      emit(AccountDetailsOnlineCallFailureState(result.messages ?? [].first));
      emit(AccountDetailsCompletedState(
          accountDetailsEntity:
              accountDetailsEntity ?? AccountDetailsEntity()));
    }
  }

  FutureOr<void> _noContactDetailsPresent(
      noContactDetailsPresent event, Emitter<AccountDetailsState> emit) async {
    emit(NoContactDetailFoundState(noContactDetailFound));
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity ?? AccountDetailsEntity()));
  }

  FutureOr<void> _onExpansionChanged(
      AccountAccordionExpandEvent event, Emitter<AccountDetailsState> emit) {
    List<AccordionEntity> accordions = [];
    accordions.addAll(accountDetailsEntity?.accordionsEntity ?? []);
    accordions[event.accordionIndex] =
        accordions[event.accordionIndex].copyWith(isExpanded: event.isExpanded);
    accountDetailsEntity =
        accountDetailsEntity?.copyWith(accordionsEntity: accordions);
    emit(AccountDetailsCompletedState(
      accountDetailsEntity: accountDetailsEntity!,
    ));
  }

  void handleAccountDetailsFailure(
      Emitter<AccountDetailsState> emit, Fail failure) {
    emit(AccountDetailsFailedState(failure.errorMessage ?? ""));
  }

  void handleAccountDetailsSuccess(
      Emitter<AccountDetailsState> emit, AccountDetailsEntity accEntity) {
    AccountDetailsEntity entity = accEntity;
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
