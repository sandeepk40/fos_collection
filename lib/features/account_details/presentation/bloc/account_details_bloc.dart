import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:fos_collection/core/collection_enums.dart";
import "../../../../core/constants/app_strings.dart";
import "../../data/datasource/remote/account_details_api.dart";
import "../../data/model/account_details_request_model.dart";
import "../../data/model/payment_history_request_model.dart";
import "../../data/repository_imp/account_details_repository_impl.dart";
import "../../domain/entities/accordion_entity.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/payment_history_entity.dart";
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
  late String hpaNumber;

  AccountDetailsBloc([AccountDetailsRepository? accountDetailsRepo])
      : super(AccountDetailsInitialState()) {
    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
  }

  FutureOr<void> _getAccountDetails(
      GetAccountDetailsEvent event, Emitter<AccountDetailsState> emit) async {
    emit(AccountDetailsInitialState());
    hpaNumber = event.accountDetailsRequestModel.hpaNumber;
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel: event.accountDetailsRequestModel);
    if (result is Success<AccountDetailsEntity>) {
      handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      handleAccountDetailsFailure(emit, result as Fail);
    }
  }

  FutureOr<void> _onExpansionChanged(AccountAccordionExpandEvent event,
      Emitter<AccountDetailsState> emit) async {
    List<AccordionEntity> accordions = [];
    accordions.addAll(accountDetailsEntity?.accordionsEntity ?? []);
    accordions[event.accordionIndex] =
        accordions[event.accordionIndex].copyWith(isExpanded: event.isExpanded);
    accountDetailsEntity =
        accountDetailsEntity?.copyWith(accordionsEntity: accordions);

    if (event.accordionType == AccAccordionType.paymentHistory &&
        event.isExpanded) {
      await getPaymentHistory(emit);
    } else {
      emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity!,
      ));
    }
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

  Future<void> getPaymentHistory(Emitter<AccountDetailsState> emit) async {
    var paymentHistoryEntity =
        accountDetailsEntity?.paymentHistoryEntity ?? PaymentHistoryEntity();
    accountDetailsEntity = accountDetailsEntity?.copyWith(
        paymentHistoryEntity: paymentHistoryEntity.copyWith(isLoading: true));
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity!));
    await Future.delayed(Duration(seconds: 2));
    final Result<PaymentHistoryEntity> result =
        await accountDetailsRepository.fetchPaymentHistory(
            paymentHistoryRequestModel:
                PaymentHistoryRequestModel(hpaNumber: hpaNumber));
    if (result is Success<PaymentHistoryEntity>) {
      accountDetailsEntity =
          accountDetailsEntity?.copyWith(paymentHistoryEntity: result.data);
      emit(AccountDetailsCompletedState(
          accountDetailsEntity: accountDetailsEntity!));
    } else if (result is Fail) {
      var failure = result as Fail;
      accountDetailsEntity = accountDetailsEntity?.copyWith(
          paymentHistoryEntity: PaymentHistoryEntity(status: kFail));
      emit(AccountDetailsCompletedState(
          accountDetailsEntity: accountDetailsEntity!));
    }
  }
}
