import "dart:io";

import "package:dls/assets/app_asset.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/get_statcard_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/legal_history_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/legal_history_response_model.dart"
    as legal_history_res;
import "package:fos_collection/features/accounts/account_details/data/repository_imp/get_statcard_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/get_statcard_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/legal_history_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/record_payment_print_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/doc_sub_type_enum_extensions.dart";
import "package:fos_collection/features/common/latlong/data/model/lat_long_response_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/customer_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/common/latlong/domain/repositories/lat_long_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/payment_history_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/qr_data_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/resend_receipt_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/services/domain/repository/battery_manager.dart";
import "package:fos_collection/features/common/services/domain/repository/remote_config_repository.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/nach/domain/repository/penny_drop_repository.dart";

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

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockResendReceiptRepository extends Mock
    implements ResendReceiptRepository {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockRecordPaymentPrintRepository extends Mock
    implements RecordPaymentPrintRepository {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockLatLongRepository extends Mock implements LatLongRepository {}

class MockLegalHistoryRepository extends Mock
    implements LegalHistoryRepository {}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

class MockGetStatCardRepository extends Mock
    implements GetStatCardRepositoryImpl {}

class MockPennyDropRepository extends Mock implements PennyDropRepository {}

class MockBatteryManager extends Mock implements BatteryManager {}

class MockQrDataRepository extends Mock implements QrDataRepository {}

class MockRemoteConfigRepository extends Mock implements RemoteConfigRepository{}

void main() {
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  late MockPaymentHistoryRepository mockPaymentHistoryRepository;
  late AccountDetailsBloc accountDetailsBloc;
  late AccountDetailsEntity accountDetailsEntity;
  late MockResendReceiptRepository mockResendReceiptRepository;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockRecordPaymentPrintRepository mockRecordPaymentPrintRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late MockLatLongRepository mockLatLongRepository;
  late MockLegalHistoryRepository mockLegalHistoryRepository;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockGetStatCardRepository mockGetStatCardRepositoryImpl;
  late MockBatteryManager mockBatteryManager;
  late MockQrDataRepository mockQrDataRepository;
  late MockRemoteConfigRepository mockRemoteConfigRepository;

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
    final methodsChannel =
        MethodChannel("flutter.baseflow.com/permissions/methods");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(methodsChannel, (methodCall) async {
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
      return null;
    });
  }

  void setupBluetoothConnection() {
    final printerChannel =
        MethodChannel("flutter_bluetooth_vt97_printer_plugin");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(printerChannel, (methodCall) async {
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
    final connectivityChannel =
        MethodChannel("dev.fluttercommunity.plus/connectivity");

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(connectivityChannel, (methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });

    final networkConnectivityInfoChannel =
        MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(networkConnectivityInfoChannel,
            (methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  void launchUri() {
    final urlLauncherChannel = MethodChannel("plugins.flutter.io/url_launcher");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(urlLauncherChannel, (methodCall) async {
      if (methodCall.method == "launchUrl") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  void locationPluginMethod() {
    final gelocatorChannel = MethodChannel("flutter.baseflow.com/geolocator");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(gelocatorChannel, (methodCall) async {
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
    mockRecordPaymentPrintRepository = MockRecordPaymentPrintRepository();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    mockLatLongRepository = MockLatLongRepository();
    mockLegalHistoryRepository = MockLegalHistoryRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
    mockGetStatCardRepositoryImpl = MockGetStatCardRepository();
    mockBatteryManager = MockBatteryManager();
    mockRemoteConfigRepository = MockRemoteConfigRepository();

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
        recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        latLongRepo: mockLatLongRepository,
        legalHistoryRepo: mockLegalHistoryRepository,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        getStatCardRepository: mockGetStatCardRepositoryImpl,
        batteryManager: mockBatteryManager,
        qrDataRepo: mockQrDataRepository,
        remoteConfigRepo: mockRemoteConfigRepository,
        pennyDropRepository: MockPennyDropRepository());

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
      when(() => mockBatteryManager.getBatteryStatus)
          .thenAnswer((_) => Future.value(
                BatteryLevelStatus.healthy,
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
      when(() => mockBatteryManager.getBatteryStatus)
          .thenAnswer((_) => Future.value(
                BatteryLevelStatus.healthy,
              ));
      accountDetailsBloc.add(GetAccountDetailsEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      final expectedStates = [
        accountDetailsBloc.state.copyWith(
          status: AccountDetailStatus.loading,
        ),
        accountDetailsBloc.state.copyWith(
            isAddAddress: false,
            isAddContact: false,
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
      when(() => mockBatteryManager.getBatteryStatus)
          .thenAnswer((_) => Future.value(
                BatteryLevelStatus.healthy,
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
                description: kResendReceiptSuccessMsg)),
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

    test(
        "emit NoContactDetailFoundState "
        "If no mobile number found for whatsapp or sms ", () async {
      accountDetailsBloc.contactNumberListEntity = [];
      accountDetailsBloc.add(ContactApplicationClickEvent(
          contactList: accountDetailsBloc.contactNumberListEntity,
          contactActionItemType: ContactActionItemType.sms,
          hpaNumber: ""));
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
            isInvalidContactNumber: false,
            isMobileNo: true)
      ];
      when(() =>
              mockAllocatedAccountsRepository.fetchAccountForSelectedHPA(hpaNo))
          .thenAnswer((_) => AllocatedAccountEntity(
                  clusterId: "",
                  customerEmail: "",
                  contactNumberList: [
                    ContactNumberEntity(
                        type: "primaryNumber",
                        phoneNumber: "12334667890",
                        id: 1,
                        isInvalidContactNumber: false,
                        isMobileNo: true)
                  ]));
      accountDetailsBloc.add(ContactApplicationClickEvent(
          contactList: accountDetailsBloc.contactNumberListEntity,
          contactActionItemType: ContactActionItemType.sms,
          hpaNumber: hpaNo));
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
            isInvalidContactNumber: true,
            isMobileNo: true),
        ContactNumberEntity(
            type: "alternateNumber",
            phoneNumber: "12334667890",
            id: 2,
            isInvalidContactNumber: true,
            isMobileNo: true)
      ];
      when(() =>
              mockAllocatedAccountsRepository.fetchAccountForSelectedHPA(hpaNo))
          .thenAnswer((_) => AllocatedAccountEntity(
                clusterId: "",
                customerEmail: "",
                contactNumberList: [
                  ContactNumberEntity(
                      type: "primaryNumber",
                      phoneNumber: "12334667890",
                      id: 1,
                      isInvalidContactNumber: true,
                      isMobileNo: true),
                  ContactNumberEntity(
                      type: "alternateNumber",
                      phoneNumber: "12334667890",
                      id: 2,
                      isInvalidContactNumber: true,
                      isMobileNo: true)
                ],
              ));
      accountDetailsBloc.add(ContactApplicationClickEvent(
          contactList: accountDetailsBloc.contactNumberListEntity,
          contactActionItemType: ContactActionItemType.sms,
          hpaNumber: hpaNo));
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
            isInvalidContactNumber: true,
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

    test(
        "emit AccountDetailsDataState "
        "when GetLegalHistoryEvent is added "
        "when getLegalHistory with success", () async {
      accountDetailsBloc.hpaNumber = hpaNo;
      when(() => mockLegalHistoryRepository.getLegalHistory(
                  legalHistoryRequestModel: LegalHistoryRequestModel(
                hpaNumber: hpaNo,
                containerKey: kLegalFilesContainerKey,
                docSubType: DocSubTypes.recallNotice.subType,
              )))
          .thenAnswer((_) => Future.value(Success(
              legal_history_res.LegalHistoryResult(
                  result: [legal_history_res.Result()]))));
      accountDetailsBloc
          .add(GetLegalHistoryEvent(docSubTypes: DocSubTypes.recallNotice));
      final expectedStates = [
        accountDetailsBloc.state
            .copyWith(status: AccountDetailStatus.legalHistoryLoading),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.legalHistorySuccess,
            legalHistoryDocs: [],
            docSubType: kLoanRecallLabel),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsDataState "
        "when GetLegalHistoryEvent is added "
        "when getLegalHistory with failure", () async {
      accountDetailsBloc.hpaNumber = hpaNo;
      when(() => mockLegalHistoryRepository.getLegalHistory(
                  legalHistoryRequestModel: LegalHistoryRequestModel(
                hpaNumber: hpaNo,
                containerKey: kLegalFilesContainerKey,
                docSubType: DocSubTypes.recallNotice.subType,
              )))
          .thenAnswer((_) => Future.value(
              Result.failure(ErrorResponse("", [kDocumentNotAvailableMsg]))));
      accountDetailsBloc
          .add(GetLegalHistoryEvent(docSubTypes: DocSubTypes.recallNotice));
      final expectedStates = [
        accountDetailsBloc.state
            .copyWith(status: AccountDetailStatus.legalHistoryLoading),
        accountDetailsBloc.state.copyWith(
            status: AccountDetailStatus.legalHistoryFailure,
            errorMessage: kDocumentNotAvailableMsg,
            accountDetailsAlert: AccountDetailsAlert(
                image: AppAsset.document_failed,
                title: kLoanRecallLabel,
                description: kDocumentNotAvailableMsg)),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsDataState "
        "when GetStatCardEvent is added "
        "when GetStatCardEvent with success", () async {
      accountDetailsBloc.hpaNumber = hpaNo;
      GetStatCardEntity getStatCardEntity =
          GetStatCardEntity(pdfData: Uint8List.fromList([]));
      when(() => mockGetStatCardRepositoryImpl.getStatCardPDF(
              getStatCardRequestModel: GetStatCardRequestModel(
            hpaNumber: hpaNo,
          ))).thenAnswer((_) => Future.value(Success(getStatCardEntity)));
      accountDetailsBloc.add(GetStatCardClickEvent(hpaNumber: hpaNo));
      final expectedStates = [
        accountDetailsBloc.state
            .copyWith(status: AccountDetailStatus.getStatCardLoading),
        accountDetailsBloc.state.copyWith(
          status: AccountDetailStatus.getStatCardSuccess,
          docType: FileType.pdf,
          statCardData: getStatCardEntity.convertStatCardToBase64(),
          fileName: "Stat Card - $hpaNo",
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit AccountDetailsDataState "
        "when GetStatCardEvent is added "
        "when getStatCardEvent with failure", () async {
      accountDetailsBloc.hpaNumber = hpaNo;
      when(() => mockGetStatCardRepositoryImpl.getStatCardPDF(
                  getStatCardRequestModel: GetStatCardRequestModel(
                hpaNumber: hpaNo,
              )))
          .thenAnswer((_) => Future.value(
              Result.failure(ErrorResponse("", [kDocumentNotAvailableMsg]))));
      accountDetailsBloc.add(GetStatCardClickEvent(hpaNumber: hpaNo));
      final expectedStates = [
        accountDetailsBloc.state
            .copyWith(status: AccountDetailStatus.getStatCardLoading),
        accountDetailsBloc.state.copyWith(
          status: AccountDetailStatus.getStatCardFailure,
          errorMessage: kDocumentNotAvailableMsg,
        ),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test("Verify when GetBatteryLevelAccDetailsEvent is added", () async {
      when(() => mockBatteryManager.getBatteryStatus)
          .thenAnswer((_) => Future.value(
                BatteryLevelStatus.healthy,
              ));
      accountDetailsBloc.add(GetBatteryLevelAccDetailsEvent());
      await untilCalled(() => mockBatteryManager.getBatteryStatus);
      verify(() => mockBatteryManager.getBatteryStatus);
    });
  });
}
