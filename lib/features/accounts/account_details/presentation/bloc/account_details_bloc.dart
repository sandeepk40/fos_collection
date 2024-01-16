import "dart:async";
import "package:bloc/bloc.dart";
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
import "../../../../common/user/data/repository_impl/user_info_data_db_source_impl.dart";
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

part "account_details_event.dart";
part "account_details_state.dart";

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsState> {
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
  late FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin ;

  AccountDetailsBloc({
    AccountDetailsRepository? accountDetailsRepo,
    PaymentHistoryRepository? paymentHistoryRepo,
    CallStatusRepository? callStatusRepository,
    OnlineCallRepository? onlineCallRepo,
    UserInfoRepository? userInfoRepo,
    ResendReceiptRepository? resendReceiptRepo,
    AllocatedAccountsRepository? allocatedAccountsRepository,
  }) : super(AccountDetailsInitialState()) {

    try {
      _flutterBluetoothVt97PrinterPlugin =
          FlutterBluetoothVt97PrinterPlugin();
        _flutterBluetoothVt97PrinterPlugin?.openDeviceConnection(
            "5C:B6:CC:86:DF:26");
    }catch(e){
      debugPrint(e.toString());
    }

    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
            AllocatedAccountApi(CollectionNetworkClient().dio));

    userInfoRepository = userInfoRepo ?? UserInfoRepositoryImpl(
        userInfoDataDBSource: UserInfoDataDBSourceImpl());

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

  FutureOr<void> _getInitialAccountDetails(GetInitialAccountDetailsEvent event,
      Emitter<AccountDetailsState> emit) async {
    contactNumberListEntity = event.listContactNumbers;
    customerEmail = event.customerEmail;
  }

  FutureOr<void> _getAccountDetails(
      GetAccountDetailsEvent event, Emitter<AccountDetailsState> emit) async {
    emit(AccountDetailsInitialState());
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
      DecideOnlineCall event, Emitter<AccountDetailsState> emit) async {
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
        emit(ShowBottomSheet(event.contactActionItemType, accountDetailsEntity,
            filterContactNumberListEntity));
        emit(AccountDetailsCompletedState(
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
      emit(ShowBottomSheet(event.contactActionItemType, accountDetailsEntity,
          filterContactNumberListEntity));
    } else {
      emit(NoContactDetailFoundState(noContactDetailFound));
    }
    emit(AccountDetailsCompletedState(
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
      OnlineCallClickEvent event, Emitter<AccountDetailsState> emit) async {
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
        emit(AccountDetailsOnlineCallSuccessState(
            callStatusEntity: result.data));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
        emit(AccountDetailsViewState(
            callerId: result.data.callId,
            status: AccountDetailStatus.callStarted,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        await getCallStatusApi(result.data.callId, emit);
      } else if (result is Fail) {
        emit(AccountDetailsOnlineCallFailureState(kFailedText));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      }
    } else {
      emit(AccountDetailsOnlineCallFailureState(noAgentDetailFound));
      emit(AccountDetailsCompletedState(
          accountDetailsEntity:
              accountDetailsEntity ?? AccountDetailsEntity()));
    }
  }

  FutureOr<void> _onCallStatusMethod(
      OnlineCallStatusEvent event, Emitter<AccountDetailsState> emit) async {
    await getCallStatusApi(event.callerId, emit);
  }

  Future<void> getCallStatusApi(
      String? callerId, Emitter<AccountDetailsState> emit) async {
    final Result<CallStatusEntity> result =
        await callStatusRepository.getCallStatus(callerId: callerId);
    if (result is Success<CallStatusEntity>) {
      if (result.data.status == AllocatedAccountsConstants.kCallStarted) {
        emit(AccountDetailsViewState(
            key: UniqueKey(),
            callerId: callerId,
            status: AccountDetailStatus.callInProgress,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      } else if (result.data.status ==
          AllocatedAccountsConstants.kCallCompleted) {
        emit(AccountDetailsViewState(
            key: UniqueKey(),
            callerId: callerId,
            status: AccountDetailStatus.callCompleted,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      }
    } else if (result is Fail) {
      emit(AccountDetailsViewState(
          callerId: callerId,
          status: AccountDetailStatus.callStatusFailure,
          hasMultipleContactNumbers: hasMultipleContactNumbers,
          contactNumberListEntity: contactNumberListEntity));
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

  FutureOr<void> _selectOnlineOfflineCallType(
    String contactNumber,
    DecideOnlineCall event,
    Emitter<AccountDetailsState> emit,
  ) async {
    var networkInfo = await _getNetworkStatus();
    if (networkInfo == false) {
      var parsedUrl = Uri.parse(kPhoneCallAction + contactNumber);
      await launchUrl(parsedUrl);
    } else {
      if ((loggedInUserMobileNumber ?? "").isNotEmpty) {
        emit(
            SelectedCustomerNumber(contactNumber, event.contactActionItemType));
        // await _onlineCallClick(contactNumber, loggedInUserMobileNumber!, emit);
      } else {
        emit(AccountDetailsOnlineCallFailureState(
            "Agent mobile number is not found. Please check."));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity:
                accountDetailsEntity ?? AccountDetailsEntity()));
      }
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
        event.isExpanded &&
        (accountDetailsEntity?.paymentHistoryEntity == null ||
            (accountDetailsEntity?.paymentHistoryEntity != null &&
                accountDetailsEntity?.paymentHistoryEntity?.status == kFail))) {
      await _getPaymentHistory(emit);
    } else {
      emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity!,
      ));
    }
  }

  void _handleAccountDetailsFailure(
      Emitter<AccountDetailsState> emit, Fail failure) {
    emit(AccountDetailsFailedState(failure.errorMessage ?? ""));
  }

  void _handleAccountDetailsSuccess(
      Emitter<AccountDetailsState> emit, AccountDetailsEntity accEntity) {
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
    emit(AccountDetailsCompletedState(accountDetailsEntity: entity));
  }

  Future<bool> _getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }

  Future<void> _getPaymentHistory(Emitter<AccountDetailsState> emit) async {
    var paymentHistoryEntity =
        accountDetailsEntity?.paymentHistoryEntity ?? PaymentHistoryEntity();
    accountDetailsEntity = accountDetailsEntity?.copyWith(
        paymentHistoryEntity: paymentHistoryEntity.copyWith(isLoading: true));
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity!));
    final UserInfoEntity userInfoEntity = await userInfoRepository.getUserInfo();
      final Result<PaymentHistoryEntity> result =
          await paymentHistoryRepository.fetchPaymentHistory(
              hpaNumber: hpaNumber,
          );

      ContactNumberEntity? contactNumberEntity;
      String contactNo = "";
      if ((accountDetailsEntity
                  ?.borrowerDetailsEntity?.contactNumbers?.length ??
              0) >
          0) {
        contactNumberEntity = accountDetailsEntity
            ?.borrowerDetailsEntity?.contactNumbers
            ?.firstWhere((element) => element.type == kPrimaryNumber);
        contactNo = contactNumberEntity?.phoneNumber ?? "";
      }

      if (result is Success<PaymentHistoryEntity>) {
        accountDetailsEntity = accountDetailsEntity?.copyWith(
            paymentHistoryEntity:
                result.data.copyWith(hpaNo: hpaNumber,
                    contactNo: contactNo,
                  state: result.data.state,
                  gstinnumber: result.data.gstinnumber,
                  mahindraFinanceBranchAddress: result.data.mahindraFinanceBranchAddress,
                  principalPlaceForBusiness: result.data.principalPlaceForBusiness,
                  branch: result.data.branch,
                  currentNACHMandateStatus: result.data.currentNACHMandateStatus,
                  payments: result.data.payments,
                ));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity: accountDetailsEntity!));
      } else if (result is Fail) {
        accountDetailsEntity = accountDetailsEntity?.copyWith(
            paymentHistoryEntity: PaymentHistoryEntity(status: kFail));
        emit(AccountDetailsCompletedState(
            accountDetailsEntity: accountDetailsEntity!));
      }
  }

  FutureOr<void> _resendReceipt(
      ResendReceiptEvent event, Emitter<AccountDetailsState> emit) async {
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity!,
        status: AccountDetailStatus.resendReceiptLoading));
    final Result<dynamic> result = await resendReceiptRepository.resendReceipt(
        hpaNumber: hpaNumber,
        receiptEmail: customerEmail,
        paymentItemEntity: event.paymentHistoryItemEntity);
    if (result is Success<dynamic> && result.data == true) {
      emit(AccountDetailsCompletedState(
          accountDetailsEntity: accountDetailsEntity!,
          status: AccountDetailStatus.resendReceiptSuccess,
          accountDetailsAlert: AccountDetailsAlert(
              image: AppAsset.document_success,
              title: kResendReceiptSuccess,
              description: kResendReceiptSuccessMsg ?? "")));
    } else if (result is Fail) {
      emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity!,
        status: AccountDetailStatus.resendReceiptFailure,
        accountDetailsAlert: AccountDetailsAlert(
            image: AppAsset.document_failed,
            title: kResendReceiptFailed,
            description: result.errorMessage ?? ""),
      ));
    }
  }

  Future<void> onPrintReceipt(
   PaymentHistoryEntity paymentHistoryEntity,
   PaymentHistoryItemEntity paymentHistoryItemEntity) async {

    UserInfoEntity userInfoEntity = await userInfoRepository.getUserInfo();

    AllocatedAccountEntity? result= allocatedAccountsRepository.fetchAccountForSelectedHPA(
        paymentHistoryEntity.hpaNo);

    PaymentReceiptEntity receiptEntity = PaymentReceiptEntity().copy(
        paymentHistoryEntity,
        paymentHistoryItemEntity,
        result!,
        userInfoEntity);

    fetchDetails(receiptEntity);

    try {

      _flutterBluetoothVt97PrinterPlugin.printData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printData(kMahindraFINANCE, kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printData(" ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printData(
          kDuplicateAccount, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(
          "$kMahindraFINANCE : (27366843287473847) ", kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(kSubHead, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printData(
          formatString(kBRANCH,paymentHistoryEntity?.branch ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printData(kReceiptRegular, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(kTransactionDetails, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(trans_details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(bottom_details, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printData(kCustExecutiveSign, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printData(formatString(kPlaceOfBusiness, paymentHistoryEntity.principalPlaceForBusiness ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData(receiptEntity.branchAddr ?? "", kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printData(formatString(kGSTINNo,receiptEntity.gstinNo ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData( kDeclaration, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printQRCode(kQrCodeUrl);

    }catch(e){
      debugPrint(e.toString());
    }
  }

  String formatString(String key, String value) {
    return '${key.padRight(30 - key.length, ' ')}: ${value}\n';
  }
  String details = '', trans_details = '',bottom_details = '';

  late StringBuffer receiptBuffer, transactionBuffer, bottomBuffer;

  void fetchDetails(PaymentReceiptEntity receiptEntity) {
    receiptBuffer = StringBuffer();
    receiptBuffer.write(formatString(kState, receiptEntity.state ?? ""));
    receiptBuffer.write(formatString( kContractNo, receiptEntity.contractNo ?? ""));
    receiptBuffer.write(formatString(kDate, receiptEntity.dateTime ?? ""));
    receiptBuffer.write(formatString(kReceptNo, receiptEntity.receiptNo ?? ""));
    receiptBuffer.write(formatString(kRcptAmt, receiptEntity.receiptAmt ?? "0"));
    receiptBuffer.write('\n');
    // receiptBuffer.write("FOURTEEN THOUSAND EIGHT HUNDRED AND FIFTY ONE RUPEES ONLY");
    details = receiptBuffer.toString();
    transactionBuffer = StringBuffer();
    if(receiptEntity.pymtType?.contains(kCash.toUpperCase())==true){
      receiptEntity.denominationList?.forEach((element) {
        transactionBuffer.write("${element.value} X ${element.quantity}  = ${element.total} \n");
      });
      transactionBuffer.write(formatString(kDenoTotal,(receiptEntity.denominationList?.fold<double>(0, (sum, item) => sum + item.total)).toString()));
      transactionBuffer.write(formatString(kTotalRcptAmt,(receiptEntity.denominationList?.fold<double>(0, (sum, item) => sum + item.total)).toString()));
    }else {
      transactionBuffer.write(formatString(kInstNo, receiptEntity.instrumentDetailsEntity?.instumentNo ?? ""));
      transactionBuffer.write(formatString(kInstDate, receiptEntity.instrumentDetailsEntity?.instumentDate ?? ""));
      transactionBuffer.write(formatString(kIfscCode,  receiptEntity.instrumentDetailsEntity?.ifscCode ?? ""));
      transactionBuffer.write(formatString(kTotalRcptAmt, receiptEntity.txtTotal?? "0"));

    }
    transactionBuffer.write('------------------------------------------------------\n');

    transactionBuffer.write(formatString(kInstallment, receiptEntity.txtInstallment?? "0"));
    transactionBuffer.write(formatString(kTxtTotal, receiptEntity.txtTotal ?? "0"));
    transactionBuffer.write(
        formatString(kPymtType, receiptEntity.pymtType ?? ""));
    transactionBuffer.write('------------------------------------------------------');
    bottomBuffer = StringBuffer();
    bottomBuffer.write(formatString(kCustName,receiptEntity.custName ?? ""));
    bottomBuffer.write(formatString(kMobile,receiptEntity.custMobile ?? ""));
    bottomBuffer.write(formatString(kCustAddr, receiptEntity.custAddress ?? ""));
    bottomBuffer.write(formatString(kEmpName, receiptEntity.empName ?? ""));
    bottomBuffer.write(formatString(kCustState, receiptEntity.state ?? ""));
    bottomBuffer.write(formatString(kOutStand, receiptEntity.outstanding ?? "" ));
    bottomBuffer.write(formatString(kAsOnDate, receiptEntity.asOnDate ?? ""));
    bottomBuffer.write(formatString(kReceptNo, "---------------------"));
    bottomBuffer.write(formatString(kRcptAmt, "---------------------"));
    bottomBuffer.write(formatString(kContNo, "---------------------"));
    bottomBuffer.write("  ");

    trans_details = transactionBuffer.toString();
    bottom_details = bottomBuffer.toString();
  }

  @override
  Future<void>  close(){
    _flutterBluetoothVt97PrinterPlugin.disconnectDevice();
    return super.close();
  }

}
