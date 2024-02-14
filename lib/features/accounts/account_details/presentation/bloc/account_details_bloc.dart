import "dart:async";
import "dart:convert";
import "dart:io" show Platform;
import "package:bloc/bloc.dart";
import "package:database/collection/user/user_info_data_db_source_impl.dart";
import "package:dls/assets/app_asset.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/const.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/datasource/remote/call_status_api.dart";
import "../../../../common/account/data/datasource/remote/online_call_api.dart";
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
import "../../../../common/latlong/data/datasource/remote/lat_long_api.dart";
import "../../data/datasource/remote/legal_history_api.dart";
import "../../data/datasource/remote/payment_history_api.dart";
import "../../data/datasource/remote/account_details_api.dart";
import "../../data/datasource/remote/resend_receipt_api.dart";
import "../../data/model/account_details_request_model.dart";
import "../../../../common/latlong/data/model/lat_long_response_model.dart";
import "../../data/model/legal_history_request_model.dart";
import "../../data/model/legal_history_response_model.dart" as legalHistoryRes;
import "../../data/repository_imp/account_details_repository_impl.dart";
import "../../../../common/latlong/data/repository_imp/lat_long_repository_impl.dart";
import "../../data/repository_imp/legal_history_repository_impl.dart";
import "../../data/repository_imp/payment_history_repository_impl.dart";
import "../../data/repository_imp/resend_receipt_repository_impl.dart";
import "../../domain/entities/accordion_entity.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/borrower_details_entity.dart";
import "../../domain/entities/customer_details_entity.dart";
import "../../domain/entities/legal_history_entity.dart";
import "../../domain/entities/payment_history_entity.dart";
import "../../domain/repositories/account_details_repository.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/repositories/legal_history_repository.dart";
import "../../domain/repositories/payment_history_repository.dart";
import "../../domain/repositories/resend_receipt_repository.dart";
import "../../../../common/latlong/domain/repositories/lat_long_repository.dart";
import "../../../../../core/utils/PrinterUtils.dart";
import "../account_details_constants.dart";
import "../ui/components/doc_sub_type_enum_extensions.dart";

part "account_details_event.dart";
part "account_details_data_state.dart";

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsDataState> {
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
  late FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin;
  String printerName = "";

  late LatLongRepository latLongRepository;
  UserInfoEntity? userInfoEntity;
  PaymentReceiptEntity? receiptEntity;
  late bool legalInitiated;
  late LegalHistoryRepository legalHistoryRepository;

  AccountDetailsBloc(
      {AccountDetailsRepository? accountDetailsRepo,
      PaymentHistoryRepository? paymentHistoryRepo,
      CallStatusRepository? callStatusRepository,
      OnlineCallRepository? onlineCallRepo,
      UserInfoRepository? userInfoRepo,
      ResendReceiptRepository? resendReceiptRepo,
      AllocatedAccountsRepository? allocatedAccountsRepository,
      LatLongRepository? latLongRepo,
      LegalHistoryRepository? legalHistoryRepo})
      : super(AccountDetailsDataState(
            status: AccountDetailStatus.initial,
            accountDetailsEntity: AccountDetailsEntity())) {
    if (Platform.isAndroid) {
      _flutterBluetoothVt97PrinterPlugin = FlutterBluetoothVt97PrinterPlugin();
    }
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
    latLongRepository = latLongRepo ??
        LatLongRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            latLongApi: LatLongApi(CollectionNetworkClient().dio));
    legalHistoryRepository = legalHistoryRepo ??
        LegalHistoryRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            legalHistoryApi: LegalHistoryApi(CollectionNetworkClient().dio));

    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
    on<OnlineCallClickEvent>(_onlineCallClick);
    on<DecideOnlineCall>(_selectContactsForCall);
    on<noContactDetailsPresent>(_noContactDetailsPresent);
    on<OnlineCallStatusEvent>(_onCallStatusMethod);
    on<ResendReceiptEvent>(_resendReceipt);
    on<PrintDataEvent>(_onPrintReceipt);
    on<LaunchContactApplicationClickEvent>(_launchContactApplication);
    on<GetLatLongEvent>(_getLatLong);
    on<ContactApplicationClickEvent>(_selectApplicationForContact);
    on<GetLegalHistoryEvent>(_getLegalHistory);
  }

  int uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }

  FutureOr<void> _getAccountDetails(GetAccountDetailsEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    contactNumberListEntity = event.listContactNumbers ?? [];
    customerEmail = event.customerEmail ?? "";
    //legalInitiated = event.legalInitiated ?? false;
    legalInitiated = true;
    emit(state.copyWith(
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
        emit(state.copyWith(
            status: AccountDetailStatus.showBottomSheet,
            actionType: event.contactActionItemType,
            contactNumberListEntity: filterContactNumberListEntity));
        emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
        ));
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
      emit(state.copyWith(
          status: AccountDetailStatus.showBottomSheet,
          actionType: event.contactActionItemType,
          contactNumberListEntity: filterContactNumberListEntity));
    } else {
      emit(state.copyWith(
        errorMessage: noContactDetailFound,
        status: AccountDetailStatus.noContactFound,
      ));
    }
    emit(state.copyWith(
      status: AccountDetailStatus.accountDetailsSuccess,
    ));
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
        emit(state.copyWith(
            callStatusEntity: result.data,
            status: AccountDetailStatus.onlineCallSuccess));
        emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
        ));
        emit(state.copyWith(
            callerId: result.data.callId,
            status: AccountDetailStatus.callStarted,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        await getCallStatusApi(result.data.callId, emit);
      } else if (result is Fail) {
        emit(state.copyWith(
            errorMessage: kFailedText,
            status: AccountDetailStatus.onlineCallFailure));
        emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
        ));
      }
    } else {
      emit(state.copyWith(
          errorMessage: noAgentDetailFound,
          status: AccountDetailStatus.noContactFound));
      emit(state.copyWith(
        status: AccountDetailStatus.accountDetailsSuccess,
      ));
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
        emit(state.copyWith(
            stateCounter: uniqueStateCounter(),
            callerId: callerId,
            status: AccountDetailStatus.callInProgress,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
        ));
      } else if (result.data.status ==
          AllocatedAccountsConstants.kCallCompleted) {
        emit(state.copyWith(
            stateCounter: uniqueStateCounter(),
            callerId: callerId,
            status: AccountDetailStatus.callCompleted,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
        ));
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          callerId: callerId,
          status: AccountDetailStatus.callStatusFailure,
          hasMultipleContactNumbers: hasMultipleContactNumbers,
          contactNumberListEntity: contactNumberListEntity));
      emit(state.copyWith(
        status: AccountDetailStatus.accountDetailsSuccess,
      ));
    }
  }

  FutureOr<void> _noContactDetailsPresent(noContactDetailsPresent event,
      Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(
        errorMessage: noContactDetailFound,
        status: AccountDetailStatus.noContactFound));
    emit(state.copyWith(
      status: AccountDetailStatus.accountDetailsSuccess,
    ));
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
        emit(state.copyWith(
            status: AccountDetailStatus.selectedCustomerNumber,
            customerNumber: contactNumber,
            actionType: event.contactActionItemType));
        // await _onlineCallClick(contactNumber, loggedInUserMobileNumber!, emit);
      } else {
        emit(state.copyWith(
            errorMessage: "Agent mobile number is not found. Please check.",
            status: AccountDetailStatus.noContactFound));
        emit(state.copyWith(status: AccountDetailStatus.accountDetailsSuccess));
      }
    }
  }

  FutureOr<void> _onExpansionChanged(AccountAccordionExpandEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    List<AccordionEntity> accordions = [];
    accordions.addAll(state.accountDetailsEntity?.accordionsEntity ?? []);
    accordions[event.accordionIndex] =
        accordions[event.accordionIndex].copyWith(isExpanded: event.isExpanded);
    var accountDetailsEntity =
        state.accountDetailsEntity?.copyWith(accordionsEntity: accordions);

    if (event.accordionType == AccAccordionType.paymentHistory &&
        event.isExpanded &&
        (accountDetailsEntity?.paymentHistoryEntity == null ||
            (accountDetailsEntity?.paymentHistoryEntity != null &&
                accountDetailsEntity?.paymentHistoryEntity?.status == kFail))) {
      await _getPaymentHistory(emit, accountDetailsEntity!);
    } else {
      emit(state.copyWith(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: accountDetailsEntity,
      ));
    }
  }

  void _handleAccountDetailsFailure(
      Emitter<AccountDetailsDataState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: AccountDetailStatus.accountDetailsFailure));
  }

  void _handleAccountDetailsSuccess(
      Emitter<AccountDetailsDataState> emit, AccountDetailsEntity accEntity) {
    AccountDetailsEntity accountDetailsEntity = accEntity;
    contactNumberListEntity =
        accEntity.borrowerDetailsEntity?.contactNumbers ?? [];
    CustomerDetailsEntity? customerDetailsEntity =
        accountDetailsEntity.customerDetailsEntity;
    customerDetailsEntity = customerDetailsEntity?.copyWith(
        contactActionItemModelList: customerDetailsEntity.getContactActionItems(
            isOffline: accountDetailsEntity.isOffline ?? false));
    LegalHistoryEntity? legalHistoryEntity = accEntity.legalHistoryEntity;
    legalHistoryEntity =
        legalHistoryEntity?.copyWith(legalInitiated: legalInitiated) ??
            LegalHistoryEntity(legalInitiated: legalInitiated);
    accountDetailsEntity = accountDetailsEntity.copyWith(
        legalHistoryEntity: legalHistoryEntity,
        customerDetailsEntity: customerDetailsEntity,
        accordionsEntity: accountDetailsEntity.getAccordions(),
        borrowerCoBorrowerTabs:
            accountDetailsEntity.getBorrowerCoBorrowerTabs());
    emit(state.copyWith(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: accountDetailsEntity));
  }

  Future<bool> _getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }

  Future<void> _getPaymentHistory(Emitter<AccountDetailsDataState> emit,
      AccountDetailsEntity accountDetailsEntity) async {
    var paymentHistoryEntity =
        accountDetailsEntity.paymentHistoryEntity ?? PaymentHistoryEntity();
    emit(state.copyWith(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: accountDetailsEntity.copyWith(
            paymentHistoryEntity:
                paymentHistoryEntity.copyWith(isLoading: true))));
    userInfoEntity = await userInfoRepository.getUserInfo();
    final Result<PaymentHistoryEntity> result =
        await paymentHistoryRepository.fetchPaymentHistory(
            hpaNumber: hpaNumber, branchCode: userInfoEntity?.branchCode ?? "");

    ContactNumberEntity? contactNumberEntity;
    String contactNo = "";
    if ((accountDetailsEntity.borrowerDetailsEntity?.contactNumbers?.length ??
            0) >
        0) {
      contactNumberEntity = accountDetailsEntity
          .borrowerDetailsEntity?.contactNumbers
          ?.firstWhere((element) => element.type == kPrimaryNumber);
      contactNo = contactNumberEntity?.phoneNumber ?? "";
    }

    if (result is Success<PaymentHistoryEntity>) {
      emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity.copyWith(
              paymentHistoryEntity: result.data.copyWith(
            hpaNo: hpaNumber,
            contactNo: contactNo,
            state: result.data.state,
            gstinnumber: result.data.gstinnumber,
            mahindraFinanceBranchAddress:
                result.data.mahindraFinanceBranchAddress,
            principalPlaceForBusiness: result.data.principalPlaceForBusiness,
            branch: result.data.branch,
            currentNACHMandateStatus: result.data.currentNACHMandateStatus,
            payments: result.data.payments,
          ))));
    } else if (result is Fail) {
      emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity.copyWith(
              paymentHistoryEntity: PaymentHistoryEntity(status: kFail))));
    }
  }

  FutureOr<void> _resendReceipt(
      ResendReceiptEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(status: AccountDetailStatus.resendReceiptLoading));
    final Result<dynamic> result = await resendReceiptRepository.resendReceipt(
        hpaNumber: hpaNumber,
        receiptEmail: customerEmail,
        paymentItemEntity: event.paymentHistoryItemEntity);
    if (result is Success<dynamic> && result.data == true) {
      emit(state.copyWith(
          status: AccountDetailStatus.resendReceiptSuccess,
          accountDetailsAlert: AccountDetailsAlert(
              image: AppAsset.document_success,
              title: kResendReceiptSuccess,
              description: kResendReceiptSuccessMsg)));
    } else if (result is Fail) {
      emit(state.copyWith(
        status: AccountDetailStatus.resendReceiptFailure,
        accountDetailsAlert: AccountDetailsAlert(
            image: AppAsset.document_failed,
            title: kResendReceiptFailed,
            description: result.errorMessage ?? ""),
      ));
    }
  }

  Future<void> _onPrintReceipt(
      PrintDataEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(
        status: AccountDetailStatus.printReceiptLoading,
        isPrinterConnected: state.isPrinterConnected ?? false));

    if (event.printerName.startsWith(kEvolutePrefix)) {
      printerName = kEvolutePrefix;
      if (state.isPrinterConnected == true) {
        emit(state.copyWith(
            status: AccountDetailStatus.printReceiptSuccess,
            stateCounter: uniqueStateCounter(),
            isPrinterConnected: true));
        await PrinterUtils.printEvoluteReceipt(
            _flutterBluetoothVt97PrinterPlugin,
            event.historyEntity,
            event.itemEntity,
            receiptEntity!);
      } else {
        await _flutterBluetoothVt97PrinterPlugin
            .openEvoluteDeviceConnection(event.printerId)
            .then((value) async {
          if (value?.contains("success") == true) {
            printerName = kEvolutePrefix;
            AllocatedAccountEntity? result = allocatedAccountsRepository
                .fetchAccountForSelectedHPA(event.historyEntity.hpaNo);

            receiptEntity = PaymentReceiptEntity().copy(event.historyEntity,
                event.itemEntity, result!, userInfoEntity ?? UserInfoEntity());
            emit(state.copyWith(
                status: AccountDetailStatus.printReceiptSuccess,
                stateCounter: uniqueStateCounter(),
                isPrinterConnected: true));
            if (receiptEntity != null) {
              await PrinterUtils.printEvoluteReceipt(
                  _flutterBluetoothVt97PrinterPlugin,
                  event.historyEntity,
                  event.itemEntity,
                  receiptEntity!);
            }
          } else {
            emit(state.copyWith(
                status: AccountDetailStatus.printReceiptSuccess,
                stateCounter: uniqueStateCounter()));
          }
        });
      }
    }
    if (event.printerName.startsWith(kVisiontekPrefix)) {
      if (state.isPrinterConnected == true) {
        await Future.delayed(Duration(seconds: 4));
        emit(state.copyWith(
            status: AccountDetailStatus.printReceiptSuccess,
            stateCounter: uniqueStateCounter(),
            isPrinterConnected: true));
        await PrinterUtils.printVisionTekReceipt(
            _flutterBluetoothVt97PrinterPlugin,
            event.historyEntity,
            event.itemEntity,
            receiptEntity!);
      } else {
        await _flutterBluetoothVt97PrinterPlugin
            .openVisiontekDeviceConnection(event.printerId)
            .then((value) async {
          if (value?.contains("success") == true) {
            printerName = kVisiontekPrefix;
            AllocatedAccountEntity? result = allocatedAccountsRepository
                .fetchAccountForSelectedHPA(event.historyEntity.hpaNo);

            receiptEntity = PaymentReceiptEntity().copy(event.historyEntity,
                event.itemEntity, result!, userInfoEntity ?? UserInfoEntity());
            await Future.delayed(Duration(seconds: 4));
            emit(state.copyWith(
                status: AccountDetailStatus.printReceiptSuccess,
                stateCounter: uniqueStateCounter(),
                isPrinterConnected: true));
            if (receiptEntity != null) {
              await PrinterUtils.printVisionTekReceipt(
                  _flutterBluetoothVt97PrinterPlugin,
                  event.historyEntity,
                  event.itemEntity,
                  receiptEntity!);
            }
          } else {
            emit(state.copyWith(
                status: AccountDetailStatus.printReceiptSuccess,
                stateCounter: uniqueStateCounter()));
          }
        });
      }
    }
  }

  FutureOr<void> _getLatLong(
      GetLatLongEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(status: AccountDetailStatus.latLongLoading));
    final Result<dynamic> result =
        await latLongRepository.fetchLatLong(address: event.address);
    if (result is Success<dynamic> && result.data is LocationData) {
      emit(state.copyWith(
          status: AccountDetailStatus.latLongSuccess,
          latitude: result.data.lat,
          longitude: result.data.lng));
    } else if (result is Fail) {
      emit(state.copyWith(
          status: AccountDetailStatus.latLongFailure,
          errorMessage: result.errorMessage));
    }
  }

  FutureOr<void> _selectApplicationForContact(
      ContactApplicationClickEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    refineMobileNumberFromContactNumberEntityModel(event.contactList);
    int numberOfContactNumber = _checkNumberOfMobileContacts();

    if (numberOfContactNumber == 0) {
      _handleNoContactNumberError(emit, event.contactActionItemType);
    } else if (numberOfContactNumber == 1 &&
        filterContactNumberListEntity.first.isContactNumberValid == true) {
      emit(state.copyWith(
          status: AccountDetailStatus.launchApplicationForContact,
          contactNumberListEntity: filterContactNumberListEntity,
          actionType: event.contactActionItemType));
    } else if (numberOfContactNumber >= 1) {
      emit(state.copyWith(
          status: AccountDetailStatus.showBottomSheet,
          actionType: event.contactActionItemType,
          contactNumberListEntity: filterContactNumberListEntity));
    }

    emit(state.copyWith(
      status: AccountDetailStatus.accountDetailsSuccess,
    ));
  }

  FutureOr<void> _handleNoContactNumberError(
      emit, ContactActionItemType? contactActionItemType) {
    emit(state.copyWith(
        errorMessage: noContactDetailFound,
        status: AccountDetailStatus.noMobileNumberFound,
        actionType: contactActionItemType));
    emit(state.copyWith(
      status: AccountDetailStatus.accountDetailsSuccess,
    ));
  }

  FutureOr<void> _launchContactApplication(
      LaunchContactApplicationClickEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    if (Platform.isAndroid) {
      if (event.contactActionItemType == ContactActionItemType.whatsApp) {
        bool isAppInstalledOnAndroid = await canLaunchUrl(Uri.parse(
            "${AccountDetailsConstant.kWhatAppAndroidUrl}${event.contactNumberEntity?.phoneNumber}"));
        if (isAppInstalledOnAndroid) {
          await launchUrl(Uri.parse(
              "${AccountDetailsConstant.kWhatAppAndroidUrl}${event.contactNumberEntity?.phoneNumber}"));
        } else {
          await launchUrl(
              Uri.parse(AccountDetailsConstant.kwhatsAppPlayStoreUrl));
        }
      } else if (event.contactActionItemType == ContactActionItemType.sms) {
        await launchUrl(Uri.parse(
            "${AccountDetailsConstant.kSmsConstant}${event.contactNumberEntity?.phoneNumber}"));
      }
    } else {
      if (event.contactActionItemType == ContactActionItemType.whatsApp) {
        bool isAppInstalledOnIos = await canLaunchUrl(Uri.parse(
            "${AccountDetailsConstant.kWhatAppIosUrl}${event.contactNumberEntity?.phoneNumber}"));
        if (isAppInstalledOnIos) {
          await launchUrl(Uri.parse(
              "${AccountDetailsConstant.kWhatAppIosUrl}${event.contactNumberEntity?.phoneNumber}"));
        } else {
          await launchUrl(
              Uri.parse(AccountDetailsConstant.kwhatsAppAppStoreUrl));
        }
      } else if (event.contactActionItemType == ContactActionItemType.sms) {
        await launchUrl(Uri.parse(
            "${AccountDetailsConstant.kSmsConstant}${event.contactNumberEntity?.phoneNumber}"));
      }
    }
  }

  void refineMobileNumberFromContactNumberEntityModel(
      List<ContactNumberEntity> listContactNumber) {
    filterContactNumberListEntity.clear();
    filterContactNumberListEntity.addAll(listContactNumber);

    filterContactNumberListEntity.retainWhere((element) =>
        (element.phoneNumber?.isNotEmpty ?? false) &&
        (element.isMobileNo == true));
  }

  int _checkNumberOfMobileContacts() {
    int mobileContactCount = 0;
    if (filterContactNumberListEntity.isNotEmpty) {
      for (var list in filterContactNumberListEntity) {
        if (list.isMobileNo == true) {
          mobileContactCount++;
        }
      }
    }
    return mobileContactCount;
  }

  FutureOr<void> _getLegalHistory(
      GetLegalHistoryEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(status: AccountDetailStatus.legalHistoryLoading));

    List<Uint8List>? tempList = [];
    List<Uint8List>? tempPDFList = [];
    tempList.add(CommonUtils.uint8ListFromBase64String(Const.image1));
    tempList.add(CommonUtils.uint8ListFromBase64String(Const.image2));
    tempList.add(CommonUtils.uint8ListFromBase64String(Const.image3));
    tempPDFList.add(CommonUtils.uint8ListFromBase64String(Const.pdf1));
    emit(state.copyWith(
        status: AccountDetailStatus.legalHistorySuccess,
        legalHistoryDocs: tempList,
        legalHistoryPDFDocs: tempPDFList,
        docSubType: event.docSubTypes.subType));

    // final Result<dynamic> result = await legalHistoryRepository.getLegalHistory(
    //     legalHistoryRequestModel: LegalHistoryRequestModel(
    //         containerKey: kLegalFilesContainerKey,
    //         hpaNumber: hpaNumber,
    //         docSubType: event.docSubTypes.subType));
    // if (result is Success<dynamic> &&
    //     result.data is legalHistoryRes.LegalHistoryResult) {
    //   List<Uint8List> legalHistoryDocs = [];
    //   List<Uint8List> legalHistoryPDFDocs = [];
    //   legalHistoryRes.LegalHistoryResult legalHistory =
    //       result.data as legalHistoryRes.LegalHistoryResult;
    //   if ((legalHistory.result?.length ?? 0) > 0) {
    //     legalHistory.result?.forEach((legalFile) {
    //       if (legalFile.fileData != null && legalFile.fileData!.isNotEmpty) {
    //         if(legalFile.fileName?.contains(".pdf") ?? false){
    //           legalHistoryPDFDocs.add(
    //               CommonUtils.uint8ListFromBase64String(legalFile.fileData!));
    //         }else{
    //           legalHistoryDocs.add(
    //               CommonUtils.uint8ListFromBase64String(legalFile.fileData!));
    //         }
    //       }
    //     });
    //     emit(state.copyWith(
    //         status: AccountDetailStatus.legalHistorySuccess,
    //         legalHistoryDocs: legalHistoryDocs,
    //         legalHistoryPDFDocs: legalHistoryPDFDocs,
    //         docSubType: event.docSubTypes.subType));
    //   } else {
    //     emit(state.copyWith(status: AccountDetailStatus.legalHistoryFailure));
    //   }
    // } else if (result is Fail) {
    //   emit(state.copyWith(
    //       status: AccountDetailStatus.legalHistoryFailure,
    //       errorMessage: result.errorMessage));
    // }
  }

  @override
  Future<void> close() {
    if (Platform.isAndroid) {
      try {
        if (printerName.startsWith(kEvolutePrefix)) {
          _flutterBluetoothVt97PrinterPlugin.disconnectEvoluteDevice();
        }
        if (printerName.startsWith(kVisiontekPrefix)) {
          _flutterBluetoothVt97PrinterPlugin.disconnectVisiontekDevice();
        }
      } catch (e) {
        debugPrint(e.toString());
      }
    }
    return super.close();
  }
}
