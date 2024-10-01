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
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byKey(AddContactOtpWidgetKeys.scaffold), findsOneWidget);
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
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc
        .add(OnVerifyOtpForPrimaryNo("1234", "7777777777", "1234", null, []));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc
        .add(OnVerifyOtpForPrimaryNo("1234", "6666666666", "1234", null, []));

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
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        "1234", "7777777777", "1234", AddressEntity(), []));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnResendOtp("6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        "1234", "6666666666", "1234", AddressEntity(), []));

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
        "1234", "7777777777", "1234", AddressEntity(), []));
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
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        "1234", "7777777777", "1234", AddressEntity(), []));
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
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          primaryAddressEntity: AddressEntity(),
          contactNumberEntity: [],
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        "1234", "7777777777", "1234", AddressEntity(), []));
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
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryMobileNumber: "6666666666",
          primaryAddressEntity: AddressEntity(),
          contactNumberEntity: [],
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        "1234", "7777777777", "1234", AddressEntity(), []));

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
          mobileNumber: "7777777777",
          hpaNumber: "123456",
          primaryAddressEntity: AddressEntity(),
          primaryMobileNumber: "6666666666",
          contactNumberEntity: [],
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        "1234", "7777777777", "1234", AddressEntity(), []));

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
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(
        "1234", "7777777777", "1234", AddressEntity(), []));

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
}
