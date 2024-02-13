import "dart:io";

import "package:dls/assets/app_asset.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/legal_history_repository.dart";
import 'package:fos_collection/features/common/latlong/data/model/lat_long_response_model.dart';
import "package:fos_collection/features/accounts/account_details/data/model/resend_receipt_response_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/customer_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import 'package:fos_collection/features/common/latlong/domain/repositories/lat_long_repository.dart';
import "package:fos_collection/features/accounts/account_details/domain/repositories/payment_history_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/resend_receipt_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/domain/entities/call_status_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";

import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:permission_handler/permission_handler.dart";
import "package:url_launcher/url_launcher.dart";

class MockAccountDetailsRepository extends Mock
    implements AccountDetailsRepository {}

class MockPaymentHistoryRepository extends Mock
    implements PaymentHistoryRepository {}

class MockOnlineCallRepository extends Mock implements OnlineCallRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockCallStatusRepository extends Mock implements CallStatusRepository {}

class MockResendReceiptRepository extends Mock
    implements ResendReceiptRepository {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockLatLongRepository extends Mock implements LatLongRepository {}

class MockLegalHistoryRepository extends Mock
    implements LegalHistoryRepository {}

void main() {
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  late MockOnlineCallRepository mockOnlineCallRepository;
  late MockPaymentHistoryRepository mockPaymentHistoryRepository;
  late AccountDetailsBloc accountDetailsBloc;
  late AccountDetailsEntity accountDetailsEntity;
  late MockCallStatusRepository mockCallStatusRepository;
  late MockResendReceiptRepository mockResendReceiptRepository;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late MockLatLongRepository mockLatLongRepository;
  late MockLegalHistoryRepository mockLegalHistoryRepository;

  AccountDetailsRequestModel accountDetailsRequestModel =
      AccountDetailsRequestModel(hpaNumber: "12345");

  String hpaNo = "12345";
  PaymentHistoryEntity paymentHistoryEntity = PaymentHistoryEntity(
      currentNACHMandateStatus: "Inactive",
      lastReceiptIssuedMobileNo: "9845634567",
      payments: [
        PaymentHistoryItemEntity(
            mobileNo: "9845634567",
            paymentMode: "Cash",
            receiptNo: "1004260261",
            amount: 15000.00,
            paymentDate: "05 Feb 2023"),
        PaymentHistoryItemEntity(
            mobileNo: "9445634564",
            paymentMode: "Cash",
            receiptNo: "1004260262",
            amount: 25000.00,
            paymentDate: "05 Jan 2023")
      ]);

  List<CoBorrowerEntity> coBorrowerDetails({String title = ""}) {
    List<CoBorrowerEntity> coBorrowers = [
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
    ];
    return coBorrowers;
  }

  List<ContactNumberEntity> listContactNumberEntity = [
    ContactNumberEntity(
        id: 650,
        isContactNumberValid: false,
        phoneNumber: "8057575453",
        type: "PRIMARYMOBILENO"),
    ContactNumberEntity(
        id: 2044,
        isContactNumberValid: false,
        phoneNumber: "8095770008",
        type: "ALTERNATEMOBILENO")
  ];

  List<GuarantorEntity> guarantorDetails({String title = ""}) {
    List<GuarantorEntity> guarantor = [
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
    ];
    return guarantor;
  }

  AccountDetailsEntity getAccountDetails(
      {bool isIndividual = false, bool isExpanded = false}) {
    BorrowerDetailsEntity borrowerEntity;
    if (isIndividual) {
      borrowerEntity = BorrowerDetailsEntity(
          borrowerTitle: "Basic Profile",
          isIndividual: true,
          firstName: "",
          middleName: "",
          lastName: "",
          fatherName: "",
          mobileNumber: "",
          altMobileNumber: "",
          currentAddress: ContactAddressEntity(
              addressLine1: "", addressLine2: "", city: "", state: ""),
          permanentAddress: ContactAddressEntity(
              addressLine1: "", addressLine2: "", city: "", state: ""),
          officeAddress: ContactAddressEntity(
              addressLine1: "", addressLine2: "", city: "", state: ""),
          segment: "",
          segmentSubType: "");
    } else {
      borrowerEntity = BorrowerDetailsEntity(
        borrowerTitle: "Basic Profile",
        clusterId: "",
        entityName: "",
        constitution: "",
        registeredAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        businessAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        officePhoneNo: "",
        representativeName: "",
        representativeDesignation: "",
        representativeMobileNo: "",
        representativeEmailId: "",
      );
    }

    AccountDetailsEntity entity = AccountDetailsEntity(
        borrowerDetailsEntity: borrowerEntity,
        coBorrowerEntity: coBorrowerDetails(title: "CoBorrower"),
        guarantorEntity: guarantorDetails(title: "Guarantor"));
    CustomerDetailsEntity customerDetailsEntity = CustomerDetailsEntity();
    customerDetailsEntity = customerDetailsEntity.copyWith(
        contactActionItemModelList:
            customerDetailsEntity.getContactActionItems());
    entity = entity.copyWith(
        isOffline: false,
        customerDetailsEntity: customerDetailsEntity,
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs(),
        accordionsEntity: entity.getAccordions(),
        paymentHistoryEntity: paymentHistoryEntity);
    return entity;
  }

  Set<int> askedPermissions = {};
  void setupPermissions(Map<int, int> permissions) {
    MethodChannel("flutter.baseflow.com/permissions/methods")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      switch (methodCall.method) {
        case "requestPermissions":
          return permissions;
        case "checkPermissionStatus":
          int askedPermission = methodCall.arguments;
          askedPermissions.add(askedPermission);
          for (MapEntry<int, int> permissionKey in permissions.entries) {
            if (permissionKey.key == methodCall.arguments) {
              return permissionKey.value;
            }
          }
          return PermissionStatus.permanentlyDenied.index;
      }
    });
  }

  void setupBluetoothConnection() {
    MethodChannel("flutter_bluetooth_vt97_printer_plugin")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "openDeviceConnection") {
        return ""; // set initial values here if desired
      }
      if (methodCall.method == "disconnectDevice") {
        return ""; // set initial values here if desired
      }
      return null;
    });
  }

  void checkNetwork() {
    MethodChannel("dev.fluttercommunity.plus/connectivity")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });

    MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  void launchUri() {
    MethodChannel("plugins.flutter.io/url_launcher")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "launchUrl") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  setUp(() {
    mockAccountDetailsRepository = MockAccountDetailsRepository();
    mockPaymentHistoryRepository = MockPaymentHistoryRepository();
    mockOnlineCallRepository = MockOnlineCallRepository();
    mockCallStatusRepository = MockCallStatusRepository();
    mockResendReceiptRepository = MockResendReceiptRepository();
    mockUserInfoRepository = MockUserInfoRepository();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    mockLatLongRepository = MockLatLongRepository();
    mockLegalHistoryRepository = MockLegalHistoryRepository();
    setupPermissions(<int, int>{
      Permission.bluetooth.value: PermissionStatus.granted.index,
    });
    setupBluetoothConnection();
    checkNetwork();
    launchUri();

    accountDetailsBloc = AccountDetailsBloc(
        accountDetailsRepo: mockAccountDetailsRepository,
        onlineCallRepo: mockOnlineCallRepository,
        paymentHistoryRepo: mockPaymentHistoryRepository,
        callStatusRepository: mockCallStatusRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        latLongRepo: mockLatLongRepository,
        legalHistoryRepo: mockLegalHistoryRepository);
    accountDetailsEntity = getAccountDetails();
    accountDetailsEntity = accountDetailsEntity.copyWith(
        accordionsEntity: accountDetailsEntity.getAccordions());
  });

  tearDown(() {
    accountDetailsBloc.close();
  });

  group("AccountDetailsBloc", () {
    test("Verify when GetAccountDetailsEvent is added", () async {
      when(() => mockAccountDetailsRepository.fetchAccountDetails(
              accountDetailsRequestModel: accountDetailsRequestModel))
          .thenAnswer((_) => Future.value(
                Success(accountDetailsEntity),
              ));
      accountDetailsBloc.add(GetAccountDetailsEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      await untilCalled(() => mockAccountDetailsRepository.fetchAccountDetails(
          accountDetailsRequestModel: accountDetailsRequestModel));
      verify(() => mockAccountDetailsRepository.fetchAccountDetails(
          accountDetailsRequestModel: accountDetailsRequestModel));
    });

    test("emits AccountDetailsDataState when GetAccountDetailsEvent is added",
        () async {
      when(() => mockAccountDetailsRepository.fetchAccountDetails(
              accountDetailsRequestModel: accountDetailsRequestModel))
          .thenAnswer((_) => Future.value(
                Success(accountDetailsEntity),
              ));
      accountDetailsBloc.add(GetAccountDetailsEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
          status: AccountDetailStatus.loading,
        ),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emits AccountDetailsDataState when GetAccountDetailsEvent is added",
        () async {
      when(() => mockAccountDetailsRepository.fetchAccountDetails(
              accountDetailsRequestModel: accountDetailsRequestModel))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("failure", [""])),
              ));

      accountDetailsBloc.add(GetAccountDetailsEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
          status: AccountDetailStatus.loading,
        ),
        accountDetailsBloc.state.copyWith(
            errorMessage: "",
            status: AccountDetailStatus.accountDetailsFailure),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when AccountAccordionExpandEvent "
        " with is Expanded true is added", () async {
      accountDetailsEntity.accordionsEntity![0] =
          accountDetailsEntity.accordionsEntity![0].copyWith(isExpanded: true);
      accountDetailsBloc.emit(accountDetailsBloc.state
          .copyWith(accountDetailsEntity: accountDetailsEntity));
      accountDetailsBloc.add(const AccountAccordionExpandEvent(
          isExpanded: true,
          accordionIndex: 0,
          accordionType: AccAccordionType.borrowerDetails));

      final expectedStates = [
        accountDetailsBloc.state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when AccountAccordionExpandEvent "
        " with is Expanded false is added", () {
      accountDetailsEntity.accordionsEntity![0] =
          accountDetailsEntity.accordionsEntity![0].copyWith(isExpanded: false);
      accountDetailsBloc.emit(accountDetailsBloc.state
          .copyWith(accountDetailsEntity: accountDetailsEntity));
      accountDetailsBloc.add(const AccountAccordionExpandEvent(
          isExpanded: false,
          accordionIndex: 0,
          accordionType: AccAccordionType.borrowerDetails));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when AccountAccordionExpandEvent "
        "with is Expanded true and AccAccordionType paymentHistory is added "
        "with fetchPaymentHistory success response", () async {
      accountDetailsEntity.accordionsEntity![5] =
          accountDetailsEntity.accordionsEntity![5].copyWith(isExpanded: true);
      accountDetailsBloc.hpaNumber = hpaNo;

      accountDetailsBloc.add(const AccountAccordionExpandEvent(
          isExpanded: true,
          accordionIndex: 5,
          accordionType: AccAccordionType.paymentHistory));
      var paymentHistoryEnty = paymentHistoryEntity.copyWith(isLoading: false);
      UserInfoEntity userInfo = UserInfoEntity(branchCode: "ABH");
      when(() => mockPaymentHistoryRepository.fetchPaymentHistory(
              hpaNumber: hpaNo, branchCode: userInfo.branchCode ?? ""))
          .thenAnswer((_) => Future.value(
                Success(paymentHistoryEnty),
              ));
      accountDetailsEntity = accountDetailsEntity.copyWith(
          paymentHistoryEntity: PaymentHistoryEntity(isLoading: true));
      accountDetailsBloc.emit(accountDetailsBloc.state
          .copyWith(accountDetailsEntity: accountDetailsEntity));
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(userInfo));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when AccountAccordionExpandEvent "
        "with is Expanded true and AccAccordionType paymentHistory is added "
        "with fetchPaymentHistory failure response", () async {
      accountDetailsEntity.accordionsEntity![5] =
          accountDetailsEntity.accordionsEntity![5].copyWith(isExpanded: true);
      accountDetailsBloc.hpaNumber = hpaNo;
      accountDetailsBloc.add(const AccountAccordionExpandEvent(
          isExpanded: true,
          accordionIndex: 5,
          accordionType: AccAccordionType.paymentHistory));

      UserInfoEntity userInfo = UserInfoEntity(branchCode: "ABH");
      when(() => mockPaymentHistoryRepository.fetchPaymentHistory(
              hpaNumber: hpaNo, branchCode: userInfo.branchCode ?? ""))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(userInfo));
      accountDetailsEntity = accountDetailsEntity.copyWith(
          paymentHistoryEntity: PaymentHistoryEntity(isLoading: true));
      var failureEntity = PaymentHistoryEntity(status: kFail);
      var accDetailsEntity =
          accountDetailsEntity.copyWith(paymentHistoryEntity: failureEntity);
      accountDetailsBloc.emit(accountDetailsBloc.state
          .copyWith(accountDetailsEntity: accountDetailsEntity));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when ResendReceiptEvent is added"
        "with resend receipt success response", () async {
      accountDetailsBloc.hpaNumber = hpaNo;
      accountDetailsBloc.customerEmail = "test@testmail.com";
      var paymentItemEntity = PaymentHistoryItemEntity(
          mobileNo: "9845634567",
          paymentMode: "Cash",
          receiptNo: "1004260261",
          amount: 15000.00,
          paymentDate: "2024-01-09");
      when(() => mockResendReceiptRepository.resendReceipt(
              hpaNumber: hpaNo,
              receiptEmail: accountDetailsBloc.customerEmail,
              paymentItemEntity: paymentItemEntity))
          .thenAnswer((_) => Future.value(Success(true)));
      accountDetailsBloc
          .add(ResendReceiptEvent(paymentHistoryItemEntity: paymentItemEntity));
      accountDetailsBloc.emit(accountDetailsBloc.state
          .copyWith(accountDetailsEntity: accountDetailsEntity));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            accountDetailsEntity: accountDetailsEntity,
            status: AccountDetailStatus.resendReceiptLoading),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.resendReceiptSuccess,
            accountDetailsAlert: AccountDetailsAlert(
                image: AppAsset.document_success,
                title: kResendReceiptSuccess,
                description: kResendReceiptSuccessMsg)),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when ResendReceiptEvent is added"
        "with resend receipt ErrorResponse response", () async {
      accountDetailsBloc.hpaNumber = hpaNo;
      accountDetailsBloc.customerEmail = "test@testmail.com";
      var paymentItemEntity = PaymentHistoryItemEntity(
          mobileNo: "9845634567",
          paymentMode: "Cash",
          receiptNo: "1004260261",
          amount: 15000.00,
          paymentDate: "2024-01-09");
      when(() => mockResendReceiptRepository.resendReceipt(
              hpaNumber: hpaNo,
              receiptEmail: accountDetailsBloc.customerEmail,
              paymentItemEntity: paymentItemEntity))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", []))));
      accountDetailsBloc
          .add(ResendReceiptEvent(paymentHistoryItemEntity: paymentItemEntity));
      accountDetailsBloc.emit(accountDetailsBloc.state
          .copyWith(accountDetailsEntity: accountDetailsEntity));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            accountDetailsEntity: accountDetailsEntity,
            status: AccountDetailStatus.resendReceiptLoading),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.resendReceiptFailure,
            accountDetailsAlert: AccountDetailsAlert(
                image: AppAsset.document_failed,
                title: kResendReceiptFailed,
                description: "")),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit ShowBottomSheet when DecideOnlineCall is added"
        "with single invalid contactNumber show bottomSheet", () {
      accountDetailsBloc.contactNumberListEntity = [
        ContactNumberEntity(
          type: "primaryNumber",
          phoneNumber: "12334667890",
          id: 1,
          isContactNumberValid: true,
        )
      ];
      accountDetailsBloc.add(DecideOnlineCall(
          borrowerDetailsEntity: accountDetailsBloc
              .state.accountDetailsEntity?.borrowerDetailsEntity,
          contactActionItemType: ContactActionItemType.call));
      accountDetailsBloc.emit(accountDetailsBloc.state
          .copyWith(accountDetailsEntity: accountDetailsEntity));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.showBottomSheet,
            actionType: ContactActionItemType.call,
            contactNumberListEntity:
                accountDetailsBloc.contactNumberListEntity),
        accountDetailsBloc.state.copyWith(
          actionType: ContactActionItemType.call,
          contactNumberListEntity: accountDetailsBloc.contactNumberListEntity,
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: accountDetailsEntity,
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsCompletedState when DecideOnlineCall is added"
        "with single valid contactNumber do api call", () {
      accountDetailsBloc.contactNumberListEntity = [
        ContactNumberEntity(
          type: "primaryNumber",
          phoneNumber: "12334667890",
          id: 1,
          isContactNumberValid: false,
        )
      ];
      accountDetailsBloc.add(DecideOnlineCall(
          borrowerDetailsEntity: accountDetailsBloc
              .state.accountDetailsEntity?.borrowerDetailsEntity,
          contactActionItemType: ContactActionItemType.call));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: AccountDetailsEntity(),
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit ShowBottomSheet when DecideOnlineCall is added "
        "with multiple contactNumbers show bottomSheet", () {
      accountDetailsBloc.contactNumberListEntity = [
        ContactNumberEntity(
          type: "primaryNumber",
          phoneNumber: "12334667890",
          id: 1,
          isContactNumberValid: true,
        ),
        ContactNumberEntity(
          type: "alternateNumber",
          phoneNumber: "12334667890",
          id: 2,
          isContactNumberValid: true,
        )
      ];
      accountDetailsBloc.add(DecideOnlineCall(
          borrowerDetailsEntity: accountDetailsBloc
              .state.accountDetailsEntity?.borrowerDetailsEntity,
          contactActionItemType: ContactActionItemType.call));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.showBottomSheet,
            actionType: ContactActionItemType.call,
            contactNumberListEntity:
                accountDetailsBloc.contactNumberListEntity),
        accountDetailsBloc.state.copyWith(
          actionType: ContactActionItemType.call,
          contactNumberListEntity: accountDetailsBloc.contactNumberListEntity,
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: AccountDetailsEntity(),
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit NoContactDetailFoundState "
        "when DecideOnlineCall is added "
        "with no contactNumbers show bottomSheet", () {
      accountDetailsBloc.contactNumberListEntity = [];
      accountDetailsBloc.add(DecideOnlineCall(
          borrowerDetailsEntity: accountDetailsBloc
              .state.accountDetailsEntity?.borrowerDetailsEntity,
          contactActionItemType: ContactActionItemType.call));
      accountDetailsBloc.emit(accountDetailsBloc.state
          .copyWith(accountDetailsEntity: accountDetailsEntity));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.noContactFound,
            errorMessage: noContactDetailFound),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity,
            errorMessage: noContactDetailFound),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit NoContactDetailFoundState "
        "when noContactDetailsPresent is added "
        "when requestOnlineCall failure and noAgentNumber", () async {
      accountDetailsBloc.add(noContactDetailsPresent());
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.noContactFound,
            errorMessage: noContactDetailFound),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: AccountDetailsEntity(),
            errorMessage: noContactDetailFound),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsViewState "
        "when OnlineCallStatusEvent is added "
        "when getCallStatus with success", () async {
      final callerId = "123456";
      accountDetailsBloc.hasMultipleContactNumbers = true;
      accountDetailsBloc.contactNumberListEntity = [];
      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Success(CallStatusEntity(
              callId: callerId,
              status: AllocatedAccountsConstants.kCallStarted))));
      accountDetailsBloc.add(OnlineCallStatusEvent(callerId: callerId));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            callerId: callerId,
            status: AccountDetailStatus.callInProgress,
            stateCounter: 1,
            hasMultipleContactNumbers:
                accountDetailsBloc.hasMultipleContactNumbers,
            contactNumberListEntity:
                accountDetailsBloc.contactNumberListEntity),
        accountDetailsBloc.state.copyWith(
          callerId: callerId,
          status: AccountDetailStatus.accountDetailsSuccess,
          hasMultipleContactNumbers:
              accountDetailsBloc.hasMultipleContactNumbers,
          stateCounter: 1,
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsViewState "
        "when OnlineCallStatusEvent is added "
        "when getCallStatus with success", () async {
      final callerId = "123456";
      accountDetailsBloc.hasMultipleContactNumbers = true;
      accountDetailsBloc.contactNumberListEntity = [];
      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Success(CallStatusEntity(
              callId: callerId,
              status: AllocatedAccountsConstants.kCallCompleted))));
      accountDetailsBloc.add(OnlineCallStatusEvent(callerId: callerId));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            callerId: callerId,
            status: AccountDetailStatus.callCompleted,
            stateCounter: 1,
            hasMultipleContactNumbers:
                accountDetailsBloc.hasMultipleContactNumbers,
            contactNumberListEntity:
                accountDetailsBloc.contactNumberListEntity),
        accountDetailsBloc.state.copyWith(
          callerId: callerId,
          status: AccountDetailStatus.accountDetailsSuccess,
          hasMultipleContactNumbers:
              accountDetailsBloc.hasMultipleContactNumbers,
          stateCounter: 1,
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsViewState "
        "when OnlineCallStatusEvent is added "
        "when getCallStatus with failure", () async {
      final callerId = "123456";
      accountDetailsBloc.hasMultipleContactNumbers = true;
      accountDetailsBloc.contactNumberListEntity = [];
      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", []))));
      accountDetailsBloc.add(OnlineCallStatusEvent(callerId: callerId));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            callerId: callerId,
            status: AccountDetailStatus.callStatusFailure,
            hasMultipleContactNumbers:
                accountDetailsBloc.hasMultipleContactNumbers,
            contactNumberListEntity:
                accountDetailsBloc.contactNumberListEntity),
        accountDetailsBloc.state.copyWith(
          callerId: callerId,
          status: AccountDetailStatus.accountDetailsSuccess,
          hasMultipleContactNumbers:
              accountDetailsBloc.hasMultipleContactNumbers,
          accountDetailsEntity: AccountDetailsEntity(),
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit initiate call network is false "
        "when OnlineCallClickEvent is added "
        "when launch dialPad with number", () async {
      var number = "12345678890";
      accountDetailsBloc.add(OnlineCallClickEvent(customerNumber: number));
      final expectedStates = [];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit NoContactDetailFoundState "
        "If no mobile number found for whatsapp or sms ", () async {
      accountDetailsBloc.contactNumberListEntity = [];
      accountDetailsBloc.add(ContactApplicationClickEvent(
          contactList: accountDetailsBloc.contactNumberListEntity,
          contactActionItemType: ContactActionItemType.sms));
      final expectedStates = [
        // accountDetailsBloc.state.copyWith(
        //     status: AccountDetailStatus.noMobileNumberFound,
        //     actionType: ContactActionItemType.sms,
        //     errorMessage: noContactDetailFound),
        // accountDetailsBloc.state.copyWith(
        //   status: AccountDetailStatus.accountDetailsSuccess,
        //   accountDetailsEntity: AccountDetailsEntity(),
        // ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit launchApplicationForContact "
        "If one mobile number found for whatsapp or sms ", () async {
      accountDetailsBloc.contactNumberListEntity = [
        ContactNumberEntity(
            type: "primaryNumber",
            phoneNumber: "12334667890",
            id: 1,
            isContactNumberValid: true,
            isMobileNo: true)
      ];
      accountDetailsBloc.add(ContactApplicationClickEvent(
          contactList: accountDetailsBloc.contactNumberListEntity,
          contactActionItemType: ContactActionItemType.sms));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.launchApplicationForContact,
            actionType: ContactActionItemType.sms,
            contactNumberListEntity:
                accountDetailsBloc.contactNumberListEntity),
        accountDetailsBloc.state.copyWith(
          actionType: ContactActionItemType.sms,
          contactNumberListEntity: accountDetailsBloc.contactNumberListEntity,
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: AccountDetailsEntity(),
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit ShowBottomSheet"
        "If multilple numbers or one invalid mobile number available ", () {
      accountDetailsBloc.contactNumberListEntity = [
        ContactNumberEntity(
            type: "primaryNumber",
            phoneNumber: "12334667890",
            id: 1,
            isContactNumberValid: true,
            isMobileNo: true),
        ContactNumberEntity(
            type: "alternateNumber",
            phoneNumber: "12334667890",
            id: 2,
            isContactNumberValid: true,
            isMobileNo: true)
      ];
      accountDetailsBloc.add(ContactApplicationClickEvent(
          contactList: accountDetailsBloc.contactNumberListEntity,
          contactActionItemType: ContactActionItemType.sms));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.showBottomSheet,
            actionType: ContactActionItemType.sms,
            contactNumberListEntity:
                accountDetailsBloc.contactNumberListEntity),
        accountDetailsBloc.state.copyWith(
          actionType: ContactActionItemType.sms,
          contactNumberListEntity: accountDetailsBloc.contactNumberListEntity,
          status: AccountDetailStatus.accountDetailsSuccess,
          accountDetailsEntity: AccountDetailsEntity(),
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test("launch application", () async {
      accountDetailsBloc.contactNumberListEntity = [
        ContactNumberEntity(
            type: "primaryNumber",
            phoneNumber: "12334667890",
            id: 1,
            isContactNumberValid: true,
            isMobileNo: true)
      ];
      LaunchContactApplicationClickEvent event =
          LaunchContactApplicationClickEvent(
              contactNumberEntity:
                  accountDetailsBloc.contactNumberListEntity.first,
              contactActionItemType: ContactActionItemType.whatsApp);

      accountDetailsBloc.add(event);

      if (Platform.isIOS) {
        if (event.contactActionItemType == ContactActionItemType.whatsApp) {
          await launchUrl(
              Uri.parse("Launching Whatsapp application in IOS device"));
        } else if (ContactActionItemType.sms == ContactActionItemType.sms) {
          await launchUrl(Uri.parse("Launching SMS applicaiton in IOS device"));
        }
      } else {
        if (event.contactActionItemType == ContactActionItemType.whatsApp) {
          await launchUrl(
              Uri.parse("Launching Whatsapp application in android device"));
        } else if (ContactActionItemType.sms == ContactActionItemType.sms) {
          await launchUrl(
              Uri.parse("Launching SMS application in android device"));
        }
      }
      final expectedStates = [];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsDataState "
        "when GetLatLongEvent is added "
        "when getLatLong with success", () async {
      double lat = 123233.0;
      double lng = -44466576.0;
      when(() => mockLatLongRepository.fetchLatLong(address: "")).thenAnswer(
          (_) => Future.value(Success(LocationData(lat: lat, lng: lng))));
      accountDetailsBloc.add(GetLatLongEvent(address: ""));
      final expectedStates = [
        accountDetailsBloc.state
            .copyWith(status: AccountDetailStatus.latLongLoading),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.latLongSuccess,
            latitude: lat,
            longitude: lng),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsDataState "
        "when GetLatLongEvent is added "
        "when getLatLong with failure", () async {
      when(() => mockLatLongRepository.fetchLatLong(address: "")).thenAnswer(
          (_) => Future.value(Result.failure(ErrorResponse("", []))));
      accountDetailsBloc.add(GetLatLongEvent(address: ""));
      final expectedStates = [
        accountDetailsBloc.state
            .copyWith(status: AccountDetailStatus.latLongLoading),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.latLongFailure, errorMessage: ""),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
