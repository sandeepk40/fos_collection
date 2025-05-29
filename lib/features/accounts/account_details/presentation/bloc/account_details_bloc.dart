import "dart:async";
import "dart:convert";
import "dart:io" show Platform;

import "package:bloc/bloc.dart";
import "package:dls/assets/app_asset.dart";
import "package:equatable/equatable.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:url_launcher/url_launcher.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/printer_utils.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/call_status_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../common/latlong/data/datasource/remote/lat_long_api.dart";
import "../../../../common/latlong/data/model/lat_long_response_model.dart";
import "../../../../common/latlong/data/repository_imp/lat_long_repository_impl.dart";
import "../../../../common/latlong/domain/repositories/lat_long_repository.dart";
import "../../../../common/services/data/respository_impl/battery_manager_impl.dart";
import "../../../../common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../../../common/services/domain/repository/battery_manager.dart";
import "../../../../common/services/domain/repository/remote_config_repository.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user_location/data/local/user_location_db_data_source.dart";
import "../../data/datasource/remote/get_qr_data_api.dart";
import "../../data/datasource/remote/payment_history_api.dart";
import "../../../../nach/data/data_source/penny_drop_api.dart";
import "../../../../nach/data/repository_impl/penny_drop_repository_impl.dart";
import "../../../../nach/domain/entities/verify_account_status_request_entity.dart";
import "../../../../nach/domain/entities/verify_account_status_response_entity.dart";
import "../../../../nach/domain/repository/penny_drop_repository.dart";
import "../../../../nach/nach_constants.dart";
import "../../data/datasource/remote/account_details_api.dart";
import "../../data/datasource/remote/legal_history_api.dart";
import "../../data/datasource/remote/record_payment_print_api.dart";
import "../../data/datasource/remote/resend_receipt_api.dart";
import "../../data/model/account_details_request_model.dart";
import "../../data/model/get_statcard_request_model.dart";
import "../../data/model/legal_history_request_model.dart";
import "../../data/model/legal_history_response_model.dart"
    as legal_history_res;
import "../../data/model/record_print_request_model.dart";
import "../../data/model/get_qr_data_request_model.dart";
import "../../data/model/get_qr_data_response.dart";
import "../../data/repository_imp/account_details_repository_impl.dart";
import "../../data/repository_imp/get_statcard_repository_impl.dart";
import "../../data/repository_imp/legal_history_repository_impl.dart";
import "../../data/repository_imp/payment_history_repository_impl.dart";
import "../../data/repository_imp/qr_data_repository_impl.dart";
import "../../data/repository_imp/receipt_pdf_repository_impl.dart";
import "../../data/repository_imp/record_payment_print_repository_impl.dart";
import "../../data/repository_imp/resend_receipt_repository_impl.dart";
import "../../domain/abstract_entities/borrower_information_abstract_entity.dart";
import "../../domain/entities/accordion_entity.dart";
import "../../domain/entities/account_details_alert_entity.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/borrower_details_entity.dart";
import "../../domain/entities/customer_details_entity.dart";
import "../../domain/entities/get_statcard_entity.dart";
import "../../domain/entities/legal_history_entity.dart";
import "../../domain/entities/payment_history_entity.dart";
import "../../domain/entities/receipt_pdf_entity.dart";
import "../../domain/entities/vehicle_location_entity.dart";
import "../../domain/repositories/account_details_repository.dart";
import "../../domain/repositories/receipt_pdf_repository.dart";
import "../../domain/repositories/get_statcard_repository.dart";
import "../../domain/repositories/legal_history_repository.dart";
import "../../domain/repositories/payment_history_repository.dart";
import "../../domain/repositories/qr_data_repository.dart";
import "../../domain/repositories/record_payment_print_repository.dart";
import "../../domain/repositories/resend_receipt_repository.dart";
import "package:collection/collection.dart";
import "../account_details_constants.dart";
import "../ui/components/doc_sub_type_enum_extensions.dart";

part "account_details_data_state.dart";

part "account_details_event.dart";

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsDataState> {
  late AccountDetailsRepository accountDetailsRepository;
  late QrDataRepository qrDataRepository;
  late PaymentHistoryRepository paymentHistoryRepository;
  late String hpaNumber;
  late bool hasMultipleContactNumbers;
  late List<ContactNumberEntity> contactNumberListEntity;
  List<ContactNumberEntity> filterContactNumberListEntity = [];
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
  late GetStatCardRepository getStatCardRepository;
  late RecordPaymentPrintRepository? recordPaymentPrintRepository;
  late UserLocationDbDataSourceImpl userLocationDbDataSourceImpl;
  late PennyDropRepository pennyDropRepository;
  late RemoteConfigRepository? remoteConfigRepository;
  final BatteryManager _batteryManager;
  late ReceiptPDFRepository receiptPDFRepository;

  AccountDetailsBloc({
    AccountDetailsRepository? accountDetailsRepo,
    PaymentHistoryRepository? paymentHistoryRepo,
    QrDataRepository? qrDataRepo,
    RecordPaymentPrintRepository? recordPaymentPrintRepo,
    ResendReceiptRepository? resendReceiptRepo,
    AllocatedAccountsRepository? allocatedAccountsRepository,
    UserLocationDbDataSourceImpl? userLocationDbDataSourceImpl,
    LatLongRepository? latLongRepo,
    LegalHistoryRepository? legalHistoryRepo,
    GetStatCardRepository? getStatCardRepository,
    PennyDropRepository? pennyDropRepository,
    BatteryManager? batteryManager,
    RemoteConfigRepository? remoteConfigRepo,
    ReceiptPDFRepository? receiptPDFRepo,
  })  : _batteryManager = batteryManager ?? BatteryManagerImpl(),
        super(AccountDetailsDataState(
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

    recordPaymentPrintRepository = recordPaymentPrintRepo ??
        RecordPaymentPrintRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            recordPrintApi: RecordPrintApi(CollectionNetworkClient().dio));

    qrDataRepository = qrDataRepo ??
        QrDataRepositoryImpl(
            getCodeDataApi: QRCodeDataApi(CollectionNetworkClient().dio));

    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
          accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
          networkInfo: NetworkConnectivityInfo(),
          accountDetailsApi: AccountDetailsApi(
            // DioHelper.getDioClientMockoon(),
            CollectionNetworkClient().dio,
          ),
        );
    paymentHistoryRepository = paymentHistoryRepo ??
        PaymentHistoryRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            paymentHistoryApi:
                PaymentHistoryApi(CollectionNetworkClient().dio));
    remoteConfigRepository = remoteConfigRepo ??
        RemoteConfigRepositoryImpl(); // RemoteConfigRepositoryImpl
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
    this.getStatCardRepository =
        getStatCardRepository ?? GetStatCardRepositoryImpl();
    this.userLocationDbDataSourceImpl =
        userLocationDbDataSourceImpl ?? UserLocationDbDataSourceImpl();

    this.pennyDropRepository = pennyDropRepository ??
        PennyDropRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            pennyDropApi: PennyDropApi(CollectionNetworkClient().dio));

    receiptPDFRepository = receiptPDFRepo ??
        ReceiptPDFRepositoryImpl(networkInfo: NetworkConnectivityInfo());

    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<GetBatteryLevelAccDetailsEvent>(_getGetBatteryLevel);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
    on<ResendReceiptEvent>(_resendReceipt);
    on<PrintDataEvent>(_onPrintReceipt);
    on<LaunchContactApplicationClickEvent>(_launchContactApplication);
    on<GetLatLongEvent>(_getLatLong);
    on<ContactApplicationClickEvent>(_selectApplicationForContact);
    on<GetStatCardClickEvent>(_getStatCard);
    on<GetLegalHistoryEvent>(_getLegalHistory);
    on<ViewMoreOrLessEvent>(_toggleViewMoreLessAlerts);
    on<PennyDropEvent>(_pennyDrop);
    on<ResetStateEvent>(_resetStateStatusEvent);
    on<ViewReceiptEvent>(_viewReceipt);
  }

  int uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }

  FutureOr<void> _resetStateStatusEvent(
      ResetStateEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(
      status: AccountDetailStatus.accountDetailsSuccess,
    ));
  }

  FutureOr<void> _getAccountDetails(GetAccountDetailsEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    contactNumberListEntity = event.listContactNumbers ?? [];
    customerEmail = event.customerEmail ?? "";
    AllocatedAccountEntity? allocatedAccountEntity = allocatedAccountsRepository
        .fetchAccountForSelectedHPA(event.accountDetailsRequestModel.hpaNumber);
    legalInitiated = allocatedAccountEntity?.legalInitiated ?? false;
    contactNumberListEntity = allocatedAccountEntity?.contactNumberList ?? [];
    emit(state.copyWith(
      status: AccountDetailStatus.loading,
    ));
    CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        userLocationDbDataSourceImpl.storeUserLocationData(
            latitude: position.latitude,
            longitude: position.longitude,
            currentDate: DateTime.now());
      }
    });
    hpaNumber = event.accountDetailsRequestModel.hpaNumber;
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel: event.accountDetailsRequestModel);

    if (result is Success<AccountDetailsEntity>) {
      _handleAccountDetailsSuccess(
          emit: emit,
          accEntity: result.data,
          paymentHistoryExpand: event.paymentHistoryExpand ?? false);
      if (event.paymentHistoryExpand ?? false) {
        await _getPaymentHistory(emit, state.accountDetailsEntity!);
      }
    } else if (result is Fail) {
      _handleAccountDetailsFailure(
        emit: emit,
        failure: result as Fail,
      );
    }
  }

  Future<AccountDetailsListener?> get _getBatteryStatusAlert async {
    BatteryLevelStatus batteryLevelStatus =
        await _batteryManager.getBatteryStatus;
    if (batteryLevelStatus == BatteryLevelStatus.warning) {
      return AccountDetailsListener.lowBatteryLevelWarning;
    } else if (batteryLevelStatus == BatteryLevelStatus.danger) {
      return AccountDetailsListener.lowBatteryLevelDanger;
    }
    return null;
  }

  FutureOr<void> _getGetBatteryLevel(GetBatteryLevelAccDetailsEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    AccountDetailsListener? accountDetailsListener =
        await _getBatteryStatusAlert;
    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      accountDetailsListener: accountDetailsListener,
    ));
  }

  FutureOr<void> _onExpansionChanged(AccountAccordionExpandEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    List<AccordionEntity> accordions = [];
    accordions.addAll(state.accountDetailsEntity?.accordionsEntity ?? []);
    accordions[event.accordionIndex] =
        accordions[event.accordionIndex].copyWith(isExpanded: event.isExpanded);
    var accountDetailsEntity =
        state.accountDetailsEntity?.copyWith(accordionsEntity: accordions);

    if (event.accordionType == AccAccordionType.vehicleLocationHistory) {
      await _getVehicleLocationHistory(emit, accountDetailsEntity!);
      return;
    }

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

  void _handleAccountDetailsFailure({
    required Emitter<AccountDetailsDataState> emit,
    required Fail failure,
    AccountDetailsListener? accountDetailsListener,
  }) {
    emit(state.copyWith(
      errorMessage: failure.errorMessage ?? "",
      status: AccountDetailStatus.accountDetailsFailure,
      accountDetailsListener: accountDetailsListener,
    ));
  }

  List<T> checkLimitedAccess<T extends BorrowerInformationEntity>(
      {required List<T> entity}) {
    if (entity.isEmpty) {
      return entity;
    }
    if (UserSessionInfo().userInfoEntity.isUserHasLimitedAccess) {
      for (var i = 0; i < entity.length; i++) {
        entity[i].mobileNumber =
            CommonUtils.getMaskedNumber(entity[i].mobileNumber ?? "");

        entity[i].contactNumbers = CommonUtils.getContactListMaskedMobileNumber(
            contactNumberEntity: entity[i].contactNumbers ?? []);
      }
    }
    return entity;
  }

  BorrowerDetailsEntity? checkBorrowerLimitedAccess(
      {required BorrowerDetailsEntity? borrowerDetailsEntity}) {
    if (UserSessionInfo().userInfoEntity.isUserHasLimitedAccess) {
      borrowerDetailsEntity?.altMobileNumber = CommonUtils.getMaskedNumber(
          borrowerDetailsEntity.altMobileNumber ?? "");
      borrowerDetailsEntity?.mobileNumber =
          CommonUtils.getMaskedNumber(borrowerDetailsEntity.mobileNumber ?? "");
      borrowerDetailsEntity?.contactNumbers =
          CommonUtils.getContactListMaskedMobileNumber(
              contactNumberEntity: borrowerDetailsEntity.contactNumbers ?? []);

      return borrowerDetailsEntity;
    }
    return borrowerDetailsEntity;
  }

  void _handleAccountDetailsSuccess(
      {required Emitter<AccountDetailsDataState> emit,
      required AccountDetailsEntity accEntity,
      AccountDetailsListener? accountDetailsListener,
      bool? paymentHistoryExpand = false}) {
    AccountDetailsEntity accountDetailsEntity = accEntity;
    accountDetailsEntity.isUserHasLimitedAccess =
        UserSessionInfo().userInfoEntity.isUserHasLimitedAccess;
    accountDetailsEntity.borrowerDetailsEntity = checkBorrowerLimitedAccess(
        borrowerDetailsEntity: accountDetailsEntity.borrowerDetailsEntity);
    accountDetailsEntity.coBorrowerEntity =
        checkLimitedAccess(entity: accountDetailsEntity.coBorrowerEntity ?? []);
    accountDetailsEntity.guarantorEntity =
        checkLimitedAccess(entity: accountDetailsEntity.guarantorEntity ?? []);
    contactNumberListEntity =
        accEntity.borrowerDetailsEntity?.contactNumbers ?? [];
    accountDetailsEntity.fILocationHistory = accEntity.fILocationHistory ?? [];
    CustomerDetailsEntity? customerDetailsEntity =
        accountDetailsEntity.customerDetailsEntity;
    customerDetailsEntity = customerDetailsEntity?.copyWith(
        contactActionItemModelList: customerDetailsEntity.getContactActionItems(
            isOffline: accountDetailsEntity.isOffline ?? false));
    LegalHistoryEntity? legalHistoryEntity = accEntity.legalHistoryEntity;
    legalHistoryEntity = legalHistoryEntity?.copyWith(
            legalInitiated:
                accountDetailsEntity.loanDetailsEntity?.legalInitiated) ??
        LegalHistoryEntity(
            legalInitiated:
                accountDetailsEntity.loanDetailsEntity?.legalInitiated);
    accountDetailsEntity = accountDetailsEntity.copyWith(
        legalHistoryEntity: legalHistoryEntity,
        customerDetailsEntity: customerDetailsEntity,
        accordionsEntity: accountDetailsEntity.getAccordions(
            paymentHistoryExpand: paymentHistoryExpand,
            isOffline: accountDetailsEntity.isOffline),
        borrowerCoBorrowerTabs:
            accountDetailsEntity.getBorrowerCoBorrowerTabs());
    emit(state.copyWith(
      status: AccountDetailStatus.accountDetailsSuccess,
      accountDetailsEntity: accountDetailsEntity,
      accountDetailsListener: accountDetailsListener,
      isAddAddress: _isAddAddress(accEntity),
      isAddContact: _isAddContactNumber(accEntity),
    ));
  }

  bool _isAddAddress(AccountDetailsEntity accEntity) {
    final addressList = accEntity.borrowerDetailsEntity?.contactAddress;
    if (addressList?.isNotEmpty == true &&
        addressList!.length < kAddressCount) {
      return true;
    }
    return false;
  }

  bool _isAddContactNumber(AccountDetailsEntity accEntity) {
    final contactNumberList = accEntity.borrowerDetailsEntity?.contactNumbers;
    if (contactNumberList?.isNotEmpty == true &&
        contactNumberList!.length < kContactsCount) {
      return true;
    }
    return false;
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
    userInfoEntity = UserSessionInfo().userInfoEntity;
    FirebaseCrashlytics.instance.log(
        "Account Details Bloc Payment History Fetch ${UserSessionInfo().userInfoEntity.name}: ${CommonUtils.getEmpCodeLastFourCharacters()} ${userInfoEntity.toString()}");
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
          ?.firstWhereOrNull((element) => element.type == kPrimaryNumber);
      contactNo = contactNumberEntity?.phoneNumber ?? "";
    }

    if (result is Success<PaymentHistoryEntity>) {
      AllocatedAccountEntity? allocatedAccountEntity =
          allocatedAccountsRepository.fetchAccountForSelectedHPA(hpaNumber);
      result.data.payments?.sort((a, b) {
        return DateTime.parse(b.paymentDate ?? "")
            .compareTo(DateTime.parse(a.paymentDate ?? ""));
      });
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
                  principalPlaceForBusiness:
                      result.data.principalPlaceForBusiness,
                  branch: result.data.branch,
                  currentNACHMandateStatus: accountDetailsEntity.isOffline ??
                          false
                      ? allocatedAccountEntity?.nachOfflineStatus
                      : accountDetailsEntity.loanBankAccountEntity?.nachStatus,
                  payments: result.data.payments,
                  userId: userInfoEntity?.empCode,
                  accountHolderName: accountDetailsEntity
                      .loanBankAccountEntity?.accountHolderName,
                  ifscCode:
                      accountDetailsEntity.loanBankAccountEntity?.ifscCode,
                  accountNumber: accountDetailsEntity
                      .loanBankAccountEntity?.bankAccountNumber,
                  nachCurrentStatusTypes: getNachType(
                      accountDetailsEntity.isOffline ?? false
                          ? allocatedAccountEntity?.nachOfflineStatus ?? ""
                          : accountDetailsEntity
                                  .loanBankAccountEntity?.nachStatus ??
                              "")))));
    } else if (result is Fail) {
      emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity.copyWith(
              paymentHistoryEntity: PaymentHistoryEntity(status: kFail))));
    }
  }

  NachCurrentStatusTypes getNachType(String currentNACHMandateStatus) {
    NachCurrentStatusTypes nachCurrentStatusTypes = NachCurrentStatusTypes.none;
    if (currentNACHMandateStatus.isNotEmpty) {
      switch (currentNACHMandateStatus.capitalizeWithLowercase()) {
        case kActive:
          nachCurrentStatusTypes = NachCurrentStatusTypes.active;
          break;
        case kInActive:
          nachCurrentStatusTypes = NachCurrentStatusTypes.inActive;
          break;
        case kDeclined:
          nachCurrentStatusTypes = NachCurrentStatusTypes.declined;
          break;
        case kPending:
          nachCurrentStatusTypes = NachCurrentStatusTypes.pending;
          break;
        case kRejected:
          nachCurrentStatusTypes = NachCurrentStatusTypes.rejected;
          break;
      }
    }
    return nachCurrentStatusTypes;
  }

  FutureOr<void> _resendReceipt(
      ResendReceiptEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(status: AccountDetailStatus.resendReceiptLoading));
    AllocatedAccountEntity? allocatedAccountEntity =
        allocatedAccountsRepository.fetchAccountForSelectedHPA(hpaNumber);
    final Result<dynamic> result = await resendReceiptRepository.resendReceipt(
        hpaNumber: hpaNumber,
        receiptEmail: allocatedAccountEntity?.customerEmail,
        clusterId: allocatedAccountEntity?.clusterId,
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

  Future<String> _generateQRLinkData(
      {required String refType,
      required String refNo,
      required String headerKey}) async {
    late EncryptionValue plainTextValueRequestBody;
    if (state.accountDetailsEntity?.accountType == ApiParamsConstants.finnOne) {
      plainTextValueRequestBody =
          EncryptionValue(refType: refType, refNo: refNo, headerKey: refNo);
    } else if (state.accountDetailsEntity?.accountType ==
        ApiParamsConstants.autoFin) {
      plainTextValueRequestBody =
          EncryptionValue(refType: refType, refNo: refNo, headerKey: headerKey);
    }
    final Result<GetQRDataResponseModel> result =
        await qrDataRepository.fetchQrData(
            getQRDataRequestModel: GetQRDataRequestModel(
                encryptionValue: plainTextValueRequestBody));
    if (result is Success<GetQRDataResponseModel>) {
      return result.data.data?.encryptionValue ?? "";
    } else {
      return jsonEncode(plainTextValueRequestBody);
    }
  }

  Future<void> _onPrintReceipt(
      PrintDataEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(
        status: AccountDetailStatus.printReceiptLoading,
        isPrinterConnected: state.isPrinterConnected ?? false));
    try {
      const platform = MethodChannel("SMS_CHANNEL");
      platform.invokeMethod("saveLogo", {});
    } catch (e) {
      debugPrint(e.toString());
    }
    var encryptedValue = await _generateQRLinkData(
        refNo: event.itemEntity.receiptNo ?? "",
        refType: "RT",
        headerKey: event.itemEntity.receiptHeaderKey ?? "");

    if (event.printerName.startsWith(kEvolutePrefix)) {
      printerName = kEvolutePrefix;
      if (state.isPrinterConnected == true) {
        emit(state.copyWith(
            status: AccountDetailStatus.printReceiptSuccess,
            stateCounter: uniqueStateCounter(),
            isPrinterConnected: true));
        // await _flutterBluetoothVt97PrinterPlugin.printEvoluteData("\n", 2);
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

            receiptEntity = PaymentReceiptEntity().copy(
                event.historyEntity,
                event.itemEntity,
                result!,
                userInfoEntity ?? UserInfoEntity(),
                encryptedValue);
            await Future.delayed(Duration(seconds: 4));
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
        }).onError((error, stackTrace) {
          emit(state.copyWith(
              status: AccountDetailStatus.printReceiptSuccess,
              stateCounter: uniqueStateCounter()));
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

            receiptEntity = PaymentReceiptEntity().copy(
                event.historyEntity,
                event.itemEntity,
                result!,
                userInfoEntity ?? UserInfoEntity(),
                encryptedValue);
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

    final RecordPrintRequestModel recordPrintRequestModel =
        RecordPrintRequestModel(
            hpaNo: event.historyEntity.hpaNo ?? "",
            receiptNo: event.itemEntity.receiptNo ?? "",
            amount: event.itemEntity.amount.toString(),
            mode: event.itemEntity.paymentMode ?? "",
            mobileNumber: event.historyEntity.contactNo ?? "");
    _onPrintReceiptClick(recordPrintRequestModel, emit);
  }

  FutureOr<void> _onPrintReceiptClick(
      RecordPrintRequestModel recordPrintRequestModel,
      Emitter<AccountDetailsDataState> emit) async {
    final Result<dynamic>? result =
        await recordPaymentPrintRepository?.paymentRecordReceipt(
            recordPrintRequestModel: recordPrintRequestModel);
    if (result is Success<dynamic>) {
      await _getPaymentHistory(emit, state.accountDetailsEntity!);
    }
  }

  Future<String?> getPDDUrl() async {
    final pddUrl =
        (await remoteConfigRepository?.getRemoteConfigData())?.pddUrl;
    return pddUrl;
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

  FutureOr<void> _getStatCard(GetStatCardClickEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(status: AccountDetailStatus.getStatCardLoading));
    final Result<dynamic> result = await getStatCardRepository.getStatCardPDF(
        getStatCardRequestModel:
            GetStatCardRequestModel(hpaNumber: event.hpaNumber));
    if (result is Success<GetStatCardEntity>) {
      emit(state.copyWith(
        status: AccountDetailStatus.getStatCardSuccess,
        docType: FileType.pdf,
        statCardData: result.data.convertStatCardToBase64(),
        fileName: "Stat Card - ${event.hpaNumber}",
      ));
    } else if (result is Fail) {
      emit(state.copyWith(
          status: AccountDetailStatus.getStatCardFailure,
          errorMessage: result.errorMessage));
    }
  }

  FutureOr<void> _viewReceipt(
      ViewReceiptEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(status: AccountDetailStatus.getStatCardLoading));
    final Result<dynamic> result = await receiptPDFRepository.getReceiptPDF(
        receiptNo: event.itemEntity.receiptNo ?? "");
    if (result is Success<ReceiptPDFEntity>) {
      emit(state.copyWith(
        status: AccountDetailStatus.getStatCardSuccess,
        docType: FileType.pdf,
        statCardData: result.data.convertStatCardToBase64(),
        fileName: "Receipt - ${event.itemEntity.receiptNo}",
      ));
    } else if (result is Fail) {
      emit(state.copyWith(
          status: AccountDetailStatus.getStatCardFailure,
          errorMessage: result.errorMessage));
    }
  }

  FutureOr<void> _selectApplicationForContact(
      ContactApplicationClickEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    if (event.contactList.isEmpty) {
      AllocatedAccountEntity? allocatedAccountEntity =
          allocatedAccountsRepository
              .fetchAccountForSelectedHPA(event.hpaNumber);
      refineMobileNumberFromContactNumberEntityModel(
          allocatedAccountEntity?.contactNumberList ?? []);
    } else {
      refineMobileNumberFromContactNumberEntityModel(event.contactList);
    }
    int numberOfContactNumber = _checkNumberOfMobileContacts();

    if (numberOfContactNumber == 0) {
      _handleNoContactNumberError(emit, event.contactActionItemType);
    } else if (numberOfContactNumber == 1 &&
        filterContactNumberListEntity.first.isInvalidContactNumber == false) {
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

    final Result<dynamic> result = await legalHistoryRepository.getLegalHistory(
        legalHistoryRequestModel: LegalHistoryRequestModel(
            containerKey: kLegalFilesContainerKey,
            hpaNumber: hpaNumber,
            docSubType: event.docSubTypes.subType));
    if (result is Success<dynamic> &&
        result.data is legal_history_res.LegalHistoryResult) {
      List<Uint8List> legalHistoryDocs = [];
      List<Uint8List> legalHistoryPDFDocs = [];
      legal_history_res.LegalHistoryResult legalHistory =
          result.data as legal_history_res.LegalHistoryResult;
      if ((legalHistory.result?.length ?? 0) > 0) {
        legalHistory.result?.forEach((legalFile) {
          if (legalFile.fileData != null && legalFile.fileData!.isNotEmpty) {
            if (legalFile.fileName?.contains(".pdf") ?? false) {
              legalHistoryPDFDocs.add(
                  CommonUtils.uint8ListFromBase64String(legalFile.fileData!));
            } else {
              legalHistoryDocs.add(
                  CommonUtils.uint8ListFromBase64String(legalFile.fileData!));
            }
          }
        });
        legalSuccessHistory(
            event.docSubTypes, emit, legalHistoryDocs, legalHistoryPDFDocs);
      } else {
        legalFailHistory(event.docSubTypes, emit);
      }
    } else if (result is Fail) {
      legalFailHistory(event.docSubTypes, emit);
    }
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

  Future<void> _pennyDrop(
      PennyDropEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(status: AccountDetailStatus.pennyDropDialogLoading));

    VerifyAccountStatusRequestEntity requestEntity =
        VerifyAccountStatusRequestEntity(
      accountNumber: event.paymentHistoryEntity?.accountNumber,
      accountHolderName: event.paymentHistoryEntity?.accountHolderName,
      ifscCode: event.paymentHistoryEntity?.ifscCode,
      type: state.accountDetailsEntity?.borrowerDetailsEntity?.isIndividual ??
              false
          ? NACHConstants.kIndividualValue
          : NACHConstants.kNonIndividualValue,
      loanAccountNumber: state.accountDetailsEntity?.hpaNumber,
    );

    final Result<VerifyBankAccountStatusResponseEntity> result =
        await pennyDropRepository.verifyBankAccountStatus(
            requestEntity: requestEntity);
    if (result is Success<VerifyBankAccountStatusResponseEntity>) {
      emit(state.copyWith(
          nameMatchResponseEntity: result.data,
          status: AccountDetailStatus.pennyDropNameMatchSuccess));
    } else if (result is Fail) {
      int count = state.tryAgainButtonCount;
      if (event.isTryAgain) {
        count += 1;
      }
      emit(state.copyWith(
          status: AccountDetailStatus.pennyDropFailure,
          tryAgainButtonCount: count));
    }
  }

  void legalSuccessHistory(
      DocSubTypes type,
      Emitter<AccountDetailsDataState> emit,
      List<Uint8List> legalHistoryDocs,
      List<Uint8List> legalHistoryPDFDocs) {
    switch (type) {
      case DocSubTypes.recallNotice:
        emitLegalSuccessHistory(
            emit, kLoanRecallLabel, legalHistoryDocs, legalHistoryPDFDocs);
        break;
      case DocSubTypes.demandNotice:
        emitLegalSuccessHistory(
            emit, kDemandLabel, legalHistoryDocs, legalHistoryPDFDocs);
        break;
      case DocSubTypes.arbNotice:
        emitLegalSuccessHistory(
            emit, kArbiLabel, legalHistoryDocs, legalHistoryPDFDocs);
        break;
      default:
        throw Exception("Unknown subtype string");
    }
  }

  void emitLegalSuccessHistory(
      Emitter<AccountDetailsDataState> emit,
      String appBarTitle,
      List<Uint8List> legalHistoryDocs,
      List<Uint8List> legalHistoryPDFDocs) {
    emit(state.copyWith(
        status: AccountDetailStatus.legalHistorySuccess,
        legalHistoryDocs: legalHistoryDocs,
        legalHistoryPDFDocs: legalHistoryPDFDocs,
        docSubType: appBarTitle));
  }

  void legalFailHistory(
      DocSubTypes type, Emitter<AccountDetailsDataState> emit) {
    switch (type) {
      case DocSubTypes.recallNotice:
        emitLegalFailHistory(emit, kLoanRecallLabel);
        break;
      case DocSubTypes.demandNotice:
        emitLegalFailHistory(emit, kDemandLabel);
        break;
      case DocSubTypes.arbNotice:
        emitLegalFailHistory(emit, kArbiLabel);
        break;
      default:
        throw Exception("Unknown subtype string");
    }
  }

  void emitLegalFailHistory(
      Emitter<AccountDetailsDataState> emit, String errorTitle) {
    emit(state.copyWith(
      status: AccountDetailStatus.legalHistoryFailure,
      errorMessage: kDocumentNotAvailableMsg,
      accountDetailsAlert: AccountDetailsAlert(
          image: AppAsset.document_failed,
          title: errorTitle,
          description: kDocumentNotAvailableMsg),
    ));
  }

  Future<void> _toggleViewMoreLessAlerts(
      ViewMoreOrLessEvent event, Emitter<AccountDetailsDataState> emit) async {
    emit(state.copyWith(
        status: AccountDetailStatus.alertExpansionCollapse,
        isAlertListExpanded: !(event.isAlertListExpanded ?? false)));
  }

  Future<void> _getVehicleLocationHistory(Emitter<AccountDetailsDataState> emit,
      AccountDetailsEntity accountDetailsEntity) async {
    var vehicleHistoryEntity =
        accountDetailsEntity.vehicleLocationEntity ?? VehicleLocationEntity();
    emit(state.copyWith(
      accountDetailsEntity: accountDetailsEntity.copyWith(
        vehicleLocationEntity: vehicleHistoryEntity.copyWith(isLoading: true),
      ),
    ));

    final Result<VehicleLocationEntity> result = await accountDetailsRepository
        .fetchVehicleLocationHistory(hpaNumber: accountDetailsEntity.hpaNumber);

    if (result is Success<VehicleLocationEntity>) {
      emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity.copyWith(
              vehicleLocationEntity: result.data.copyWith(
                  isLoading: false,
                  vehicleLocationDetails:
                      result.data.vehicleLocationDetails))));
    } else if (result is Fail) {
      emit(state.copyWith(
        status: AccountDetailStatus.accountDetailsSuccess,
        accountDetailsEntity: accountDetailsEntity.copyWith(
          vehicleLocationEntity: VehicleLocationEntity(
              vehicleLocationDetails: [], isLoading: false),
        ),
      ));
    }
  }
}
