import "package:connectivity_plus/connectivity_plus.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/resend_receipt_response_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/customer_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/payment_history_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/qr_data_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/resend_receipt_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/call_status_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:fos_collection/features/common/user/data/datasource/remote/user_info_api.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_repository_impl.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";

import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "package:permission_handler/permission_handler.dart";

class MockAccountDetailsRepository extends Mock
    implements AccountDetailsRepository {}

class MockPaymentHistoryRepository extends Mock
    implements PaymentHistoryRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockResendReceiptRepository extends Mock
    implements ResendReceiptRepository {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

class MockQrDataRepository extends Mock implements QrDataRepository {}

void main() {
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  late MockPaymentHistoryRepository mockPaymentHistoryRepository;
  late AccountDetailsBloc accountDetailsBloc;
  late AccountDetailsEntity accountDetailsEntity;
  late MockResendReceiptRepository mockResendReceiptRepository;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockQrDataRepository mockQrDataRepository;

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
        isInvalidContactNumber: false,
        phoneNumber: "8057575453",
        type: "PRIMARYMOBILENO"),
    ContactNumberEntity(
        id: 2044,
        isInvalidContactNumber: false,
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

  void locationPluginMethod() {
    MethodChannel("flutter.baseflow.com/geolocator")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "getCurrentPosition") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  setUp(() {
    mockAccountDetailsRepository = MockAccountDetailsRepository();
    mockPaymentHistoryRepository = MockPaymentHistoryRepository();
    mockResendReceiptRepository = MockResendReceiptRepository();
    mockUserInfoRepository = MockUserInfoRepository();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
    mockQrDataRepository = MockQrDataRepository();

    locationPluginMethod();
    setupPermissions(<int, int>{
      Permission.bluetooth.value: PermissionStatus.granted.index,
    });
    setupBluetoothConnection();
    checkNetwork();
    launchUri();

    accountDetailsBloc = AccountDetailsBloc(
        accountDetailsRepo: mockAccountDetailsRepository,
        paymentHistoryRepo: mockPaymentHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        qrDataRepo: mockQrDataRepository);
    accountDetailsEntity = getAccountDetails();
    accountDetailsEntity = accountDetailsEntity.copyWith(
        accordionsEntity: accountDetailsEntity.getAccordions());
  });

  tearDown(() {
    //accountDetailsBloc.close();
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
      String customerEmail = "test@testmail.com";
      String clusterId = "123456";
      var paymentItemEntity = PaymentHistoryItemEntity(
          mobileNo: "9845634567",
          paymentMode: "Cash",
          receiptNo: "1004260261",
          amount: 15000.00,
          paymentDate: "2024-01-09");
      when(() => mockResendReceiptRepository.resendReceipt(
              hpaNumber: hpaNo,
              receiptEmail: customerEmail,
              clusterId: clusterId,
              paymentItemEntity: paymentItemEntity))
          .thenAnswer((_) => Future.value(Success(true)));
      when(() =>
              mockAllocatedAccountsRepository.fetchAccountForSelectedHPA(hpaNo))
          .thenAnswer((_) => AllocatedAccountEntity(
              clusterId: clusterId, customerEmail: customerEmail));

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
                description: kResendReceiptSuccessMsg ?? "")),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when ResendReceiptEvent is added"
        "with resend receipt ErrorResponse response", () async {
      accountDetailsBloc.hpaNumber = hpaNo;
      String customerEmail = "test@testmail.com";
      String clusterId = "123456";
      var paymentItemEntity = PaymentHistoryItemEntity(
          mobileNo: "9845634567",
          paymentMode: "Cash",
          receiptNo: "1004260261",
          amount: 15000.00,
          paymentDate: "2024-01-09");
      when(() => mockResendReceiptRepository.resendReceipt(
              hpaNumber: hpaNo,
              receiptEmail: customerEmail,
              clusterId: clusterId,
              paymentItemEntity: paymentItemEntity))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", []))));
      when(() =>
              mockAllocatedAccountsRepository.fetchAccountForSelectedHPA(hpaNo))
          .thenAnswer((_) => AllocatedAccountEntity(
              clusterId: clusterId, customerEmail: customerEmail));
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
  });
}
