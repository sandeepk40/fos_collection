import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/features/add_contact/add_number/data/repository_imp/generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/add_number/domain/repositories/generate_otp_repository.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/re_generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/verify_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/domain/repositories/re_generate_otp_repository.dart";
import "package:fos_collection/features/add_contact/verify_number/domain/repositories/verify_otp_repository.dart";
import "package:fos_collection/features/add_contact/verify_number/presentation/bloc/verify_otp_bloc.dart";
import "package:fos_collection/features/add_contact/verify_number/presentation/ui/screens/otp_screen_add_contact.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/add_address/data/repository_impl/add_address_repository_impl.dart";
import "package:fos_collection/features/common/add_address/domain/repositories/add_address_repository.dart";
import "package:fos_collection/features/common/contact_address/data/repository_impl/cutomer_contact_details_repository_impl.dart";
import "package:fos_collection/features/common/contact_address/domain/repositories/customer_contact_details_repository.dart";
import "package:mocktail/mocktail.dart";

import "../../../../../common/testable_widget_wrapper.dart";
import "../../../../mock_data/mock_add_contact_data_source.dart";
import "../../../../mock_data/mock_otp_screen_add_contact_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void checkNetwork() {
  final connectivityChannel =
      MethodChannel("dev.fluttercommunity.plus/connectivity");
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(connectivityChannel, (methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });

  final networkConnectivityInfoChannel =
      MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo");
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(networkConnectivityInfoChannel,
          (methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    checkNetwork();
  });

  testWidgets("Verify Otp Initial Launch", (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc addAddressBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => addAddressBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          primaryAddressEntity: null,
          contactNumberEntity: [],
          verify: false,
          isUnverified: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byKey(AddContactOtpWidgetKeys.scaffold), findsOneWidget);
    await tester.tap(find.byIcon(FOSIcons.back_icon));
  });

  testWidgets("On Verify Otp Process", (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => verifyOtpBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: null,
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          verify: false,
          isUnverified: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "7777777777",
        hpaNumber: "1234",
        primaryAddressEntity: null,
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "6666666666",
        hpaNumber: "1234",
        primaryAddressEntity: null,
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddContactOtpWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("On Verify Otp Process Failure to get the contact list",
      (WidgetTester tester) async {
    final MockAddAddressApiFailure mockAddAddressApi =
        MockAddAddressApiFailure();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => verifyOtpBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          primaryAddressEntity: AddressEntity(),
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "7777777777",
        hpaNumber: "1234",
        primaryAddressEntity: AddressEntity(),
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "6666666666",
        hpaNumber: "1234",
        primaryAddressEntity: AddressEntity(),
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddContactOtpWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("On Verify Primary Number Otp Failure",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApiFailure());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => verifyOtpBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          verify: false,
          isUnverified: false,
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "7777777777",
        hpaNumber: "1234",
        primaryAddressEntity: AddressEntity(),
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));
  });

  testWidgets("On Verify Primary Number With Internet",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApiFailure());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => verifyOtpBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "7777777777",
        hpaNumber: "1234",
        primaryAddressEntity: AddressEntity(),
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));
  });

  testWidgets("On Verify Primary Number No Internet",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtpNotConnected());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtpNotConnected(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtpNotConnected(),
        verifyOtpApi: MockVerifyOtpApiFailure());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtpNotConnected(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtpNotConnected(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => verifyOtpBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "7777777777",
        hpaNumber: "1234",
        primaryAddressEntity: AddressEntity(),
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));
  });

  testWidgets("On Verify Current Added Mobile Number Failure",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApiFailure());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => verifyOtpBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "7777777777",
        hpaNumber: "1234",
        primaryAddressEntity: AddressEntity(),
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("On Verify Current Added Mobile No Internet",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtpNotConnected(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtpNotConnected(),
            reGenerateOtpApi: MockRegenerateOtpApiFailure());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => verifyOtpBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "7777777777",
        hpaNumber: "1234",
        primaryAddressEntity: AddressEntity(),
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("More than 3 attampts for otp verification",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApiFailure());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => verifyOtpBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        pin: "1234",
        mobileNumber: "7777777777",
        hpaNumber: "1234",
        primaryAddressEntity: AddressEntity(),
        contactNumberEntity: [],
        isUnverified: false,
        verify: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Verify Otp Initial Launch with kebab helpdesk menu",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc addAddressBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => addAddressBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byKey(AddContactOtpWidgetKeys.scaffold), findsOneWidget);

    final kebabMenu = find.byType(kebabMenuButton);
    expect(kebabMenu, findsOneWidget);
    // Click on kebabMenu
    await tester.tap(kebabMenu);
    await tester.pumpAndSettle();
    await tester.tap(find.text("Raise a Ticket"));
    addAddressBloc.emit(VerifyOtpDataState(alert: VerifyOtpAlert.otpExpired));
    addAddressBloc
        .emit(VerifyOtpDataState(alert: VerifyOtpAlert.otpPrimaryFailed));
  });

  testWidgets("Verify Otp Initial emitting different states",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc addAddressBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => addAddressBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    addAddressBloc.emit(VerifyOtpDataState(isShowLoader: true));
    await tester.pump();

    expect(find.byKey(AddContactOtpWidgetKeys.scaffold), findsOneWidget);
    addAddressBloc.emit(VerifyOtpDataState(isOtpResend: true));
    await tester.pump();

    await tester.tap(find.byType(GestureDetector).first);
    await tester.pump();
  });

  testWidgets(
      "Verify Otp Initial Execute event on alternate number otp generate",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpApi());

    final VerifyOtpBloc addAddressBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => addAddressBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    addAddressBloc.add(AlternateNumberOtpGenerateEvent(""));
    await tester.pump();
  });

  testWidgets(
      "Verify Otp Initial Failed Execute event on alternate number otp generate",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetworkConnectivityInfoOtp());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final VerifyOtpRepository verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoOtp(),
        verifyOtpApi: MockVerifyOtpApi());

    final RegenerateOtpRepository reGenerateOtpRepository =
        RegenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            reGenerateOtpApi: MockRegenerateOtpApi());

    final GenerateOtpRepository generateOtpRepository =
        GenerateOtpRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoOtp(),
            generateOtpApi: MockSuccessGenerateOtpFailure());

    final VerifyOtpBloc addAddressBloc = VerifyOtpBloc(
      connectivityInfo: MockNetworkConnectivityInfoOtp(),
      addAddressRepository: addAddressRepository,
      verifyOtpRepository: verifyOtpRepository,
      reGenerateOtpRepository: reGenerateOtpRepository,
      generateOtpRepository: generateOtpRepository,
      ticker: MockTicker(),
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<VerifyOtpBloc>(
        create: (_) => addAddressBloc..add(OnOtpStartTimer()),
        child: OtpForAddContactScreenView(
          primaryAddressEntity: AddressEntity(),
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
          isUnverified: false,
          verify: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    addAddressBloc.add(AlternateNumberOtpGenerateEvent("9999999"));
    await tester.pump();
  });
}
