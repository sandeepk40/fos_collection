import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../allocated_accounts/data/datasource/remote/online_call_api.dart";
import "../../../allocated_accounts/data/model/online_call_model/online_call_response_model.dart";
import "../../../allocated_accounts/data/repository_imp/online_call_repository_impl.dart";
import "../../../allocated_accounts/domain/repositories/online_call_repository.dart";
import "../../data/datasource/remote/payment_history_api.dart";
import "../../data/datasource/remote/account_details_api.dart";
import "../../data/model/account_details_request_model.dart";
import "../../data/repository_imp/account_details_repository_impl.dart";
import "../../data/repository_imp/payment_history_repository_impl.dart";
import "../../domain/entities/accordion_entity.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/borrower_details_entity.dart";
import "../../domain/entities/payment_history_entity.dart";
import "../../domain/repositories/account_details_repository.dart";
import "../../../../network/network_service.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../domain/repositories/payment_history_repository.dart";

part "account_details_event.dart";
part "account_details_state.dart";

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsState> {
  AccountDetailsEntity? accountDetailsEntity;
  late AccountDetailsRepository accountDetailsRepository;
  late PaymentHistoryRepository paymentHistoryRepository;
  late String hpaNumber;
  late OnlineCallRepository onlineCallRepository;

  AccountDetailsBloc(
      [AccountDetailsRepository? accountDetailsRepo,
      PaymentHistoryRepository? paymentHistoryRepo,
      OnlineCallRepository? onlineCallRepo])
      : super(AccountDetailsInitialState()) {
    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    onlineCallRepository = onlineCallRepo ??
        OnlineCallRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            onlineCallApi: OnlineCallApi(CollectionNetworkClient().dio));
    paymentHistoryRepository = paymentHistoryRepo ??
        PaymentHistoryRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            paymentHistoryApi:
                PaymentHistoryApi(CollectionNetworkClient().dio));
    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
    on<OnlineCallClickEvent>(_onlineCallClick);
    on<DecideOnlineCall>(_decideOnlineCall);
    on<noContactDetailsPresent>(_noContactDetailsPresent);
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

  FutureOr<void> _decideOnlineCall(
      DecideOnlineCall event, Emitter<AccountDetailsState> emit) async {
    if (checkForSingleContact(event.borrowerDetailsEntity) == 1) {
      var selectedValue;
      var item = event.borrowerDetailsEntity ?? BorrowerDetailsEntity();
      if (item.isIndividual == true) {
        if (item.mobileNumber.toString().isNotEmpty) {
          selectedValue = item.mobileNumber.toString();
        }
        if (item.altMobileNumber.toString().isNotEmpty) {
          selectedValue = item.altMobileNumber.toString();
        }
      } else {
        if (item.representativeMobileNo.toString().isNotEmpty) {
          selectedValue = item.representativeMobileNo.toString();
        }
        if (item.officePhoneNo.toString().isNotEmpty) {
          selectedValue = item.officePhoneNo.toString();
        }
      }
      if (event.borrowerDetailsEntity?.contactNumbers
              ?.firstWhere((element) => element.phoneNumber == selectedValue)
              .isContactNumberValid ==
          false) {
        emit(ShowWrongContactBottomSheet(true, selectedValue));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
        return;
      }
      var networkInfo = NetworkConnectivityInfo();
      if (networkInfo.isConnected() == false) {
        var parsedUrl = Uri.parse(kPhoneCallAction + selectedValue);
        await launchUrl(parsedUrl);
      } else {
        emit(
            SelectedCustomerNumber(selectedValue, event.contactActionItemType));
      }
    } else if (checkForSingleContact(event.borrowerDetailsEntity) == 2) {
      emit(ShowBottomSheet(
          true, event.contactActionItemType, accountDetailsEntity));
    } else {
      emit(NoContactDetailFoundState(noContactDetailFound));
    }
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity ?? AccountDetailsEntity()));
  }

  FutureOr<void> _onlineCallClick(
      OnlineCallClickEvent event, Emitter<AccountDetailsState> emit) async {
    var networkInfo = NetworkConnectivityInfo();
    if (networkInfo.isConnected() == false) {
      var parsedUrl = Uri.parse(kPhoneCallAction + event.customerNumber!);
      await launchUrl(parsedUrl);
      return;
    }
    if (loggedInUserMobileNumber!.isNotEmpty) {
      final result =
          await onlineCallRepository.requestOnlineCall(
              customerNumber: event.customerNumber,
              agentNumber: loggedInUserMobileNumber);
      if (result is Success<OnlineCallResponseModel>) {
        emit(AccountDetailsOnlineCallSuccessState(
            onlineCallResponseModel: result.data));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      } else if(result is Fail) {
        var failure = result as Fail;
        emit(AccountDetailsOnlineCallFailureState(failure.errorMessage ?? [].first));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      }
    } else {
      emit(AccountDetailsOnlineCallFailureState(
          "Agent mobile number is not found. Please check."));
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

  FutureOr<void> _onExpansionChanged(AccountAccordionExpandEvent event,
      Emitter<AccountDetailsState> emit) async {
    List<AccordionEntity> accordions = [];
    accordions.addAll(accountDetailsEntity?.accordionsEntity ?? []);
    accordions[event.accordionIndex] =
        accordions[event.accordionIndex].copyWith(isExpanded: event.isExpanded);
    accountDetailsEntity =
        accountDetailsEntity?.copyWith(accordionsEntity: accordions);

    if (event.accordionType == AccAccordionType.paymentHistory &&
        event.isExpanded &&
        (accountDetailsEntity?.paymentHistoryEntity == null ||
            (accountDetailsEntity?.paymentHistoryEntity != null &&
                accountDetailsEntity?.paymentHistoryEntity?.status == kFail))) {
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

  int checkForSingleContact(BorrowerDetailsEntity? borrowerDetailsEntity) {
    int contactCount = 0;
    if (borrowerDetailsEntity?.isIndividual == true) {
      var mobileNumber = borrowerDetailsEntity?.mobileNumber ?? "";
      var altNumber = borrowerDetailsEntity?.altMobileNumber ?? "";
      if (mobileNumber.isNotEmpty) {
        contactCount++;
      }
      if (altNumber.isNotEmpty) {
        contactCount++;
      }
    } else {
      var mobileNumber = borrowerDetailsEntity?.representativeMobileNo ?? "";
      var altNumber = borrowerDetailsEntity?.officePhoneNo ?? "";
      if (mobileNumber.isNotEmpty) {
        contactCount++;
      }
      if (altNumber.isNotEmpty) {
        contactCount++;
      }
    }
    return contactCount;
  }

  Future<void> getPaymentHistory(Emitter<AccountDetailsState> emit) async {
    var paymentHistoryEntity =
        accountDetailsEntity?.paymentHistoryEntity ?? PaymentHistoryEntity();
    accountDetailsEntity = accountDetailsEntity?.copyWith(
        paymentHistoryEntity: paymentHistoryEntity.copyWith(isLoading: true));
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity!));
    final Result<PaymentHistoryEntity> result = await paymentHistoryRepository
        .fetchPaymentHistory(hpaNumber: hpaNumber);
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
