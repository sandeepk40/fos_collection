import "dart:async";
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

import "../../../../../../../core/collection_enums.dart";
import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../core/utils/user_session_info.dart";
import "../../../../../../../network/network_service.dart";
import "../../../../../../accounts/account_details/domain/entities/accordion_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/customer_details_entity.dart";
import "../../../../../../accounts/account_details/domain/entities/payment_history_entity.dart";
import "../../../../../../common/services/data/respository_impl/battery_manager_impl.dart";
import "../../../../../../common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../../../../../common/services/domain/repository/battery_manager.dart";
import "../../../../../../common/services/domain/repository/remote_config_repository.dart";
import "../../../../../../common/user/domain/entities/user_info_entity.dart";
import "../../data/datasource/remote/sme_account_details_api.dart";
import "../../data/datasource/remote/sme_payment_history_api.dart";
import "../../data/model/sme_account_details_request_model.dart";
import "../../data/repository_imp/sme_account_details_repository_impl.dart";
import "../../data/repository_imp/sme_payment_history_repository_impl.dart";
import "../../domain/repositories/sme_account_details_repository.dart";
import "../../domain/repositories/sme_payment_history_repository.dart";

part "sme_account_details_data_state.dart";

part "sme_account_details_event.dart";

class SmeAccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsDataState> {
  late SmeAccountDetailsRepository accountDetailsRepository;
  late SmePaymentHistoryRepository paymentHistoryRepository;
  late String hpaNumber;
  late bool hasMultipleContactNumbers;
  late String customerEmail;
  int stateCounter = 0;
  late FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin;
  String printerName = "";

  UserInfoEntity? userInfoEntity;
  late bool legalInitiated;
  late RemoteConfigRepository? remoteConfigRepository;
  final BatteryManager _batteryManager;

  SmeAccountDetailsBloc({
    SmeAccountDetailsRepository? accountDetailsRepo,
    SmePaymentHistoryRepository? paymentHistoryRepo,
    BatteryManager? batteryManager,
    RemoteConfigRepository? remoteConfigRepo,
  })  : _batteryManager = batteryManager ?? BatteryManagerImpl(),
        super(AccountDetailsDataState(
            status: AccountDetailStatus.initial,
            accountDetailsEntity: AccountDetailsEntity())) {
    if (Platform.isAndroid) {
      _flutterBluetoothVt97PrinterPlugin = FlutterBluetoothVt97PrinterPlugin();
    }

    accountDetailsRepository = accountDetailsRepo ??
        SmeAccountDetailsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          smeAccountDetailsApi: SmeAccountDetailsApi(
            // DioHelper.getDioClientMockoon(),
            CollectionNetworkClient().dio,
          ),
        );
    paymentHistoryRepository = paymentHistoryRepo ??
        SmePaymentHistoryRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            paymentHistoryApi:
                SmePaymentHistoryApi(CollectionNetworkClient().dio));
    remoteConfigRepository = remoteConfigRepo ??
        RemoteConfigRepositoryImpl(); // RemoteConfigRepositoryImpl

    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<GetBatteryLevelAccDetailsEvent>(_getGetBatteryLevel);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
    on<ResetStateEvent>(_resetStateStatusEvent);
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

  void _handleAccountDetailsSuccess(
      {required Emitter<AccountDetailsDataState> emit,
      required AccountDetailsEntity accEntity,
      AccountDetailsListener? accountDetailsListener,
      bool? paymentHistoryExpand = false}) {
    AccountDetailsEntity accountDetailsEntity = accEntity;
    accountDetailsEntity.isUserHasLimitedAccess =
        UserSessionInfo().userInfoEntity.isUserHasLimitedAccess;
    CustomerDetailsEntity? customerDetailsEntity =
        accountDetailsEntity.customerDetailsEntity;
    customerDetailsEntity = customerDetailsEntity?.copyWith(
        contactActionItemModelList:
            customerDetailsEntity.getSmeContactActionItems(
                isOffline: accountDetailsEntity.isOffline ?? false));
    accountDetailsEntity = accountDetailsEntity.copyWith(
        accordionsEntity: accountDetailsEntity.getSmeAccordions(
            paymentHistoryExpand: paymentHistoryExpand,
            isOffline: accountDetailsEntity.isOffline),
        customerDetailsEntity: customerDetailsEntity,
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
            hpaNumber: hpaNumber,
            branchCode: userInfoEntity?.branchCode ?? "",
            mobileNo: accountDetailsEntity.borrowerDetailsEntity?.mobileNumber);

    if (result is Success<PaymentHistoryEntity>) {
      result.data.payments?.sort((a, b) {
        return DateTime.parse(b.paymentDate ?? "")
            .compareTo(DateTime.parse(a.paymentDate ?? ""));
      });
      emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity.copyWith(
              paymentHistoryEntity: result.data.copyWith(
            hpaNo: hpaNumber,
            contactNo: "",
            state: result.data.state,
            payments: result.data.payments,
            userId: userInfoEntity?.empCode,
            accountHolderName:
                accountDetailsEntity.loanBankAccountEntity?.accountHolderName,
            ifscCode: accountDetailsEntity.loanBankAccountEntity?.ifscCode,
            accountNumber:
                accountDetailsEntity.loanBankAccountEntity?.bankAccountNumber,
          ))));
    } else if (result is Fail) {
      emit(state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity.copyWith(
              paymentHistoryEntity: PaymentHistoryEntity(status: kFail))));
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
