import "dart:async";
import "dart:convert";
import "dart:io" show Platform;

import "package:bloc/bloc.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:dls/assets/app_asset.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/call_status_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../../common/user_location/data/local/user_location_db_data_source.dart";
import "../../data/datasource/remote/get_qr_data_api.dart";
import "../../data/datasource/remote/payment_history_api.dart";
import "../../data/datasource/remote/account_details_api.dart";
import "../../data/datasource/remote/resend_receipt_api.dart";
import "../../data/model/account_details_request_model.dart";
import "../../data/model/get_qr_data_request_model.dart";
import "../../data/model/get_qr_data_response.dart";
import "../../data/repository_imp/account_details_repository_impl.dart";
import "../../data/repository_imp/payment_history_repository_impl.dart";
import "../../data/repository_imp/qr_data_repository_impl.dart";
import "../../data/repository_imp/resend_receipt_repository_impl.dart";
import "../../domain/entities/accordion_entity.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/payment_history_entity.dart";
import "../../domain/repositories/account_details_repository.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/repositories/payment_history_repository.dart";
import "../../domain/repositories/qr_data_repository.dart";
import "../../domain/repositories/resend_receipt_repository.dart";
import "../../../../../core/utils/PrinterUtils.dart";
import "package:collection/collection.dart";
part "account_details_event.dart";
part "account_details_data_state.dart";

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsDataState> {
  late AccountDetailsRepository accountDetailsRepository;
  late QrDataRepository qrDataRepository;
  late UserInfoRepository userInfoRepository;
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
  UserInfoEntity? userInfoEntity;
  PaymentReceiptEntity? receiptEntity;
  late UserLocationDbDataSourceImpl userLocationDbDataSourceImpl;
  AccountDetailsBloc({
    AccountDetailsRepository? accountDetailsRepo,
    PaymentHistoryRepository? paymentHistoryRepo,
    QrDataRepository? qrDataRepo,
    UserInfoRepository? userInfoRepo,
    ResendReceiptRepository? resendReceiptRepo,
    AllocatedAccountsRepository? allocatedAccountsRepository,
    UserLocationDbDataSourceImpl? userLocationDbDataSourceImpl,
  }) : super(AccountDetailsDataState(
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
    qrDataRepository = qrDataRepo ??
        QrDataRepositoryImpl(
            getCodeDataApi: QRCodeDataApi(CollectionNetworkClient().dio));
    userInfoRepository = userInfoRepo ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));

    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    paymentHistoryRepository = paymentHistoryRepo ??
        PaymentHistoryRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            paymentHistoryApi:
                PaymentHistoryApi(CollectionNetworkClient().dio));
    resendReceiptRepository = resendReceiptRepo ??
        ResendReceiptRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            resendReceiptApi: ResendReceiptApi(CollectionNetworkClient().dio));
    this.userLocationDbDataSourceImpl =
        userLocationDbDataSourceImpl ?? UserLocationDbDataSourceImpl();

    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
    on<ResendReceiptEvent>(_resendReceipt);
    on<PrintDataEvent>(_onPrintReceipt);
  }

  int uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }

  FutureOr<void> _getAccountDetails(GetAccountDetailsEvent event,
      Emitter<AccountDetailsDataState> emit) async {
    contactNumberListEntity = event.listContactNumbers ?? [];
    customerEmail = event.customerEmail ?? "";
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
      _handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      _handleAccountDetailsFailure(emit, result as Fail);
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
    //TODO: need to remove isMVPBuild changes these changes are for MVP (UDBTEY-8738)
    bool isMVPBuild = true;
    var accountDetailsEntity = accEntity;
    contactNumberListEntity =
        accEntity.borrowerDetailsEntity?.contactNumbers ?? [];
    var customerDetailsEntity = accountDetailsEntity.customerDetailsEntity;
    customerDetailsEntity = customerDetailsEntity?.copyWith(
        contactActionItemModelList: customerDetailsEntity.getContactActionItems(
            isOffline:
                isMVPBuild || (accountDetailsEntity.isOffline ?? false)));
    accountDetailsEntity = accountDetailsEntity.copyWith(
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
          ?.firstWhereOrNull((element) => element.type == kPrimaryNumber);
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
            userId: userInfoEntity?.empCode,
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
              description: kResendReceiptSuccessMsg ?? "")));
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
