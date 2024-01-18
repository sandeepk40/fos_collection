import "dart:async";
import "package:bloc/bloc.dart";
import "package:database/collection/user/user_info_data_db_source_impl.dart";
import "package:dls/assets/app_asset.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/datasource/remote/call_status_api.dart";
import "../../../../common/account/data/datasource/remote/online_call_api.dart";
import "../../../../common/account/data/model/online_call_model/online_call_response_model.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/data/repository_imp/call_status_repository_impl.dart";
import "../../../../common/account/data/repository_imp/online_call_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/call_status_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../common/account/domain/repositories/call_status_repository.dart";
import "../../../../common/account/domain/repositories/online_call_repository.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../data/datasource/remote/payment_history_api.dart";
import "../../data/datasource/remote/account_details_api.dart";
import "../../data/datasource/remote/resend_receipt_api.dart";
import "../../data/model/account_details_request_model.dart";
import "../../data/repository_imp/account_details_repository_impl.dart";
import "../../data/repository_imp/payment_history_repository_impl.dart";
import "../../data/repository_imp/resend_receipt_repository_impl.dart";
import "../../domain/entities/accordion_entity.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/borrower_details_entity.dart";
import "../../domain/entities/payment_history_entity.dart";
import "../../domain/repositories/account_details_repository.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/repositories/payment_history_repository.dart";
import "../../domain/repositories/resend_receipt_repository.dart";
import '../../../../../core/utils/PrinterUtils.dart';

part "account_details_event.dart";
part "account_details_data_state.dart";

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsDataState> {
  AccountDetailsEntity? accountDetailsEntity;
  late AccountDetailsRepository accountDetailsRepository;
  late UserInfoRepository userInfoRepository;
  late PaymentHistoryRepository paymentHistoryRepository;
  late String hpaNumber;
  late bool hasMultipleContactNumbers;
  late OnlineCallRepository onlineCallRepository;
  late List<ContactNumberEntity> contactNumberListEntity;
  List<ContactNumberEntity> filterContactNumberListEntity = [];
  late CallStatusRepository callStatusRepository;
  late ResendReceiptRepository resendReceiptRepository;
  late String customerEmail;
  late AllocatedAccountsRepository allocatedAccountsRepository;
  int stateCounter = 0;

  AccountDetailsBloc({
    AccountDetailsRepository? accountDetailsRepo,
    PaymentHistoryRepository? paymentHistoryRepo,
    CallStatusRepository? callStatusRepository,
    OnlineCallRepository? onlineCallRepo,
    UserInfoRepository? userInfoRepo,
    ResendReceiptRepository? resendReceiptRepo,
    AllocatedAccountsRepository? allocatedAccountsRepository,
  }) : super(AccountDetailsDataState(status: AccountDetailStatus.initial)) {
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));

    userInfoRepository = userInfoRepo ??
        UserInfoRepositoryImpl(
            userInfoDataDBSource:
                UserInfoDataDBSourceImpl(buildNumber: databaseSchemaVersion));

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
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            paymentHistoryApi:
                PaymentHistoryApi(CollectionNetworkClient().dio));
    this.callStatusRepository = callStatusRepository ??
        CallStatusRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            callStatusInfoApi: CallStatusApi(CollectionNetworkClient().dio));
    resendReceiptRepository = resendReceiptRepo ??
        ResendReceiptRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            resendReceiptApi: ResendReceiptApi(CollectionNetworkClient().dio));

    on<GetInitialAccountDetailsEvent>(_getInitialAccountDetails);
    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
    on<OnlineCallClickEvent>(_onlineCallClick);
    on<DecideOnlineCall>(_selectContactsForCall);
    on<noContactDetailsPresent>(_noContactDetailsPresent);
    on<OnlineCallStatusEvent>(_onCallStatusMethod);
    on<ResendReceiptEvent>(_resendReceipt);
  }

  int uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }

  FutureOr<void> _getInitialAccountDetails(GetInitialAccountDetailsEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    contactNumberListEntity = event.listContactNumbers;
    customerEmail = event.customerEmail;
  }

  FutureOr<void> _getAccountDetails(GetAccountDetailsEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    emit(AccountDetailsDataState(
      status: AccountDetailStatus.loading,
    ));
    hpaNumber = event.accountDetailsRequestModel.hpaNumber;
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel: event.accountDetailsRequestModel);
    if (result is Success<AccountDetailsEntity>) {
      _handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      _handleAccountDetailsFailure(emit, result as Fail);
    }
  }

  FutureOr<void> _selectContactsForCall(
      DecideOnlineCall event, Emitter<AccountDetailsDataState> emit) async {
    hasMultipleContactNumbers =
        _checkForNumberOfContacts(contactNumberListEntity) > 1 ? true : false;
    if (_checkForNumberOfContacts(contactNumberListEntity) == 1) {
      var selectedValue;
      selectedValue = contactNumberListEntity
          .firstWhere((element) => element.phoneNumber?.isNotEmpty == true)
          .phoneNumber;
      if (contactNumberListEntity
          .any((element) => element.isContactNumberValid ?? false)) {
        filterContactNumberListEntity.clear();
        List<ContactNumberEntity> tempContactList = [];
        tempContactList.addAll(contactNumberListEntity);
        tempContactList
            .retainWhere((element) => element.phoneNumber?.isNotEmpty ?? false);
        filterContactNumberListEntity.addAll(tempContactList);
        emit(AccountDetailsDataState(
            status: AccountDetailStatus.showBottomSheet,
            actionType: event.contactActionItemType,
            accountDetailsEntity: accountDetailsEntity,
            contactNumberListEntity: filterContactNumberListEntity));
        emit(AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
        return;
      }
      await _selectOnlineOfflineCallType(selectedValue, event, emit);
    } else if (_checkForNumberOfContacts(contactNumberListEntity) > 1) {
      filterContactNumberListEntity.clear();
      List<ContactNumberEntity> tempContactList = [];
      tempContactList.addAll(contactNumberListEntity);
      tempContactList
          .retainWhere((element) => element.phoneNumber?.isNotEmpty ?? false);
      filterContactNumberListEntity.addAll(tempContactList);
      emit(AccountDetailsDataState(
          status: AccountDetailStatus.showBottomSheet,
          actionType: event.contactActionItemType,
          accountDetailsEntity: accountDetailsEntity,
          contactNumberListEntity: filterContactNumberListEntity));
    } else {
      emit(AccountDetailsDataState(
        errorMessage: noContactDetailFound,
        status: AccountDetailStatus.noContactFound,
      ));
    }
    emit(AccountDetailsDataState(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: accountDetailsEntity ?? AccountDetailsEntity()));
  }

  int _checkForNumberOfContacts(List<ContactNumberEntity> contactNumberEntity) {
    int contactCount = 0;
    for (var list in contactNumberEntity) {
      if (list.phoneNumber?.isNotEmpty == true) {
        contactCount++;
      }
    }
    return contactCount;
  }

  FutureOr<void> _onlineCallClick(
      OnlineCallClickEvent event, Emitter<AccountDetailsDataState> emit) async {
    var networkInfo = await _getNetworkStatus();
    if (networkInfo == false) {
      var parsedUrl = Uri.parse(kPhoneCallAction + event.customerNumber!);
      await launchUrl(parsedUrl);
      return;
    }
    if ((loggedInUserMobileNumber ?? "").isNotEmpty) {
      final result = await onlineCallRepository.requestOnlineCall(
          customerNumber: event.customerNumber,
          agentNumber: loggedInUserMobileNumber);
      if (result is Success<CallStatusEntity>) {
        emit(AccountDetailsDataState(
            callStatusEntity: result.data,
            status: AccountDetailStatus.onlineCallSuccess));
        emit(AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
        emit(AccountDetailsDataState(
            callerId: result.data.callId,
            status: AccountDetailStatus.callStarted,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        await getCallStatusApi(result.data.callId, emit);
      } else if (result is Fail) {
        emit(AccountDetailsDataState(
            errorMessage: kFailedText,
            status: AccountDetailStatus.onlineCallFailure));
        emit(AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      }
    } else {
      emit(AccountDetailsDataState(
          errorMessage: noAgentDetailFound,
          status: AccountDetailStatus.noContactFound));
      emit(AccountDetailsDataState(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity:
              accountDetailsEntity ?? AccountDetailsEntity()));
    }
  }

  FutureOr<void> _onCallStatusMethod(OnlineCallStatusEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    await getCallStatusApi(event.callerId, emit);
  }

  Future<void> getCallStatusApi(
      String? callerId, Emitter<AccountDetailsDataState> emit) async {
    final Result<CallStatusEntity> result =
        await callStatusRepository.getCallStatus(callerId: callerId);
    if (result is Success<CallStatusEntity>) {
      if (result.data.status == AllocatedAccountsConstants.kCallStarted) {
        emit(AccountDetailsDataState(
            stateCounter: uniqueStateCounter(),
            callerId: callerId,
            status: AccountDetailStatus.callInProgress,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        emit(AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      } else if (result.data.status ==
          AllocatedAccountsConstants.kCallCompleted) {
        emit(AccountDetailsDataState(
            stateCounter: uniqueStateCounter(),
            callerId: callerId,
            status: AccountDetailStatus.callCompleted,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        emit(AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      }
    } else if (result is Fail) {
      emit(AccountDetailsDataState(
          callerId: callerId,
          status: AccountDetailStatus.callStatusFailure,
          hasMultipleContactNumbers: hasMultipleContactNumbers,
          contactNumberListEntity: contactNumberListEntity));
      emit(AccountDetailsDataState(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity:
              accountDetailsEntity ?? AccountDetailsEntity()));
    }
  }

  FutureOr<void> _noContactDetailsPresent(noContactDetailsPresent event,
      Emitter<AccountDetailsDataState> emit) async {
    emit(AccountDetailsDataState(
        errorMessage: noContactDetailFound,
        status: AccountDetailStatus.noContactFound));
    emit(AccountDetailsDataState(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: accountDetailsEntity ?? AccountDetailsEntity()));
  }

  FutureOr<void> _selectOnlineOfflineCallType(
    String contactNumber,
    DecideOnlineCall event,
    Emitter<AccountDetailsDataState> emit,
  ) async {
    var networkInfo = await _getNetworkStatus();
    if (networkInfo == false) {
      var parsedUrl = Uri.parse(kPhoneCallAction + contactNumber);
      await launchUrl(parsedUrl);
    } else {
      if ((loggedInUserMobileNumber ?? "").isNotEmpty) {
        emit(AccountDetailsDataState(
            status: AccountDetailStatus.selectedCustomerNumber,
            customerNumber: contactNumber,
            actionType: event.contactActionItemType));
        // await _onlineCallClick(contactNumber, loggedInUserMobileNumber!, emit);
      } else {
        emit(AccountDetailsDataState(
            errorMessage: "Agent mobile number is not found. Please check.",
            status: AccountDetailStatus.noContactFound));
        emit(AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      }
    }
  }

  FutureOr<void> _onExpansionChanged(AccountAccordionExpandEvent event,
      Emitter<AccountDetailsDataState> emit) async {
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
      await _getPaymentHistory(emit);
    } else {
      emit(AccountDetailsDataState(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: accountDetailsEntity!,
      ));
    }
  }

  void _handleAccountDetailsFailure(
      Emitter<AccountDetailsDataState> emit, Fail failure) {
    emit(AccountDetailsDataState(
        errorMessage: failure.errorMessage ?? "",
        status: AccountDetailStatus.accountDetailsFailure));
  }

  void _handleAccountDetailsSuccess(
      Emitter<AccountDetailsDataState> emit, AccountDetailsEntity accEntity) {
    AccountDetailsEntity entity = accEntity;
    contactNumberListEntity =
        accEntity.borrowerDetailsEntity?.contactNumbers ?? [];
    var customerDetailsEntity = entity.customerDetailsEntity;
    customerDetailsEntity = customerDetailsEntity?.copyWith(
        contactActionItemModelList: customerDetailsEntity.getContactActionItems(
            isOffline: entity.isOffline ?? false));
    entity = entity.copyWith(
        customerDetailsEntity: customerDetailsEntity,
        accordionsEntity: entity.getAccordions(),
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs());
    accountDetailsEntity = entity;
    emit(AccountDetailsDataState(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: entity));
  }

  Future<bool> _getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }

  Future<void> _getPaymentHistory(Emitter<AccountDetailsDataState> emit) async {
    var paymentHistoryEntity =
        accountDetailsEntity?.paymentHistoryEntity ?? PaymentHistoryEntity();
    accountDetailsEntity = accountDetailsEntity?.copyWith(
        paymentHistoryEntity: paymentHistoryEntity.copyWith(isLoading: true));
    emit(AccountDetailsDataState(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: accountDetailsEntity!));
    final UserInfoEntity userInfoEntity =
        await userInfoRepository.getUserInfo();
    final Result<PaymentHistoryEntity> result =
        await paymentHistoryRepository.fetchPaymentHistory(
            hpaNumber: hpaNumber, branchCode: userInfoEntity.branchCode ?? "");

    ContactNumberEntity? contactNumberEntity;
    String contactNo = "";
    if ((accountDetailsEntity?.borrowerDetailsEntity?.contactNumbers?.length ??
            0) >
        0) {
      contactNumberEntity = accountDetailsEntity
          ?.borrowerDetailsEntity?.contactNumbers
          ?.firstWhere((element) => element.type == kPrimaryNumber);
      contactNo = contactNumberEntity?.phoneNumber ?? "";
    }

    if (result is Success<PaymentHistoryEntity>) {
      accountDetailsEntity = accountDetailsEntity?.copyWith(
          paymentHistoryEntity: result.data.copyWith(
        hpaNo: hpaNumber,
        contactNo: contactNo,
        state: result.data.state,
        gstinnumber: result.data.gstinnumber,
        mahindraFinanceBranchAddress: result.data.mahindraFinanceBranchAddress,
        principalPlaceForBusiness: result.data.principalPlaceForBusiness,
        branch: result.data.branch,
        currentNACHMandateStatus: result.data.currentNACHMandateStatus,
        payments: result.data.payments,
      ));
      emit(AccountDetailsDataState(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity!));
    } else if (result is Fail) {
      accountDetailsEntity = accountDetailsEntity?.copyWith(
          paymentHistoryEntity: PaymentHistoryEntity(status: kFail));
      emit(AccountDetailsDataState(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity!));
    }
  }

  FutureOr<void> _resendReceipt(
      ResendReceiptEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(AccountDetailsDataState(
        accountDetailsEntity: accountDetailsEntity!,
        status: AccountDetailStatus.resendReceiptLoading));
    final Result<dynamic> result = await resendReceiptRepository.resendReceipt(
        hpaNumber: hpaNumber,
        receiptEmail: customerEmail,
        paymentItemEntity: event.paymentHistoryItemEntity);
    if (result is Success<dynamic> && result.data == true) {
      emit(AccountDetailsDataState(
          accountDetailsEntity: accountDetailsEntity!,
          status: AccountDetailStatus.resendReceiptSuccess,
          accountDetailsAlert: AccountDetailsAlert(
              image: AppAsset.document_success,
              title: kResendReceiptSuccess,
              description: kResendReceiptSuccessMsg ?? "")));
    } else if (result is Fail) {
      emit(AccountDetailsDataState(
        accountDetailsEntity: accountDetailsEntity!,
        status: AccountDetailStatus.resendReceiptFailure,
        accountDetailsAlert: AccountDetailsAlert(
            image: AppAsset.document_failed,
            title: kResendReceiptFailed,
            description: result.errorMessage ?? ""),
      ));
    }
  }

  Future<PaymentReceiptEntity> onPrintReceipt(
      FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin,
      PaymentHistoryEntity paymentHistoryEntity,
      PaymentHistoryItemEntity paymentHistoryItemEntity) async {
    UserInfoEntity userInfoEntity = await userInfoRepository.getUserInfo();

    AllocatedAccountEntity? result = allocatedAccountsRepository
        .fetchAccountForSelectedHPA(paymentHistoryEntity.hpaNo);

    PaymentReceiptEntity receiptEntity = PaymentReceiptEntity().copy(
        paymentHistoryEntity,
        paymentHistoryItemEntity,
        result!,
        userInfoEntity);
    return receiptEntity;
  }
}
