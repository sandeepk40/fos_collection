import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/add_address/add_address_widget_keys.dart";
import "package:fos_collection/features/common/add_address/data/repository_impl/add_address_repository_impl.dart";
import "package:fos_collection/features/common/add_address/domain/entities/add_address_enums.dart";
import "package:fos_collection/features/common/add_address/domain/repositories/add_address_repository.dart";
import "package:fos_collection/features/common/add_address/presentation/bloc/add_address_bloc.dart";
import "package:fos_collection/features/common/add_address/presentation/ui/add_address_screen.dart";
import "package:fos_collection/features/common/contact_address/data/repository_impl/cutomer_contact_details_repository_impl.dart";
import "package:fos_collection/features/common/contact_address/domain/repositories/customer_contact_details_repository.dart";
import "package:mocktail/mocktail.dart";

import "../../../../fe_tracking/mock_data/mock_fe_tracking_data_source.dart";
import "../../../testable_widget_wrapper.dart";
import "../../mock_data/mock_add_address_datasource.dart";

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

  testWidgets("Add Address Initial Launch", (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          hpaNumber: "12345678",
          addAddressScreenActions: MockAddAddressScreenActions(),
          phoneNumber: "13333444",
          clusterId: "",
          email: "",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);
  });

  // testWidgets("Add Address UpdateFieldDataEvent Event",
  //     (WidgetTester tester) async {
  //   final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
  //
  //   final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
  //       networkInfo: MockNetWorkConnectivity(),
  //       addAddressApi: mockAddAddressApi,
  //       allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
  //       masterDatabaseConnector: MockMasterDatabaseConnector());
  //
  //   final AddAddressBloc addAddressBloc = AddAddressBloc(
  //     addAddressRepository: addAddressRepository,
  //   );
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<AddAddressBloc>(
  //       create: (_) => addAddressBloc,
  //       child: AddAdressView(
  //         addressType: "Correspondence Address",
  //         phoneNumber: "11222222",
  //         hpaNumber: "12345678",
  //         addAddressScreenActions: MockAddAddressScreenActions(),
  //       ),
  //     ),
  //   );
  //
  //   addAddressBloc
  //     ..add(UpdateFieldDataEvent(
  //         addAddressFields: AddAddressFields.addressLine1, value: "123"));
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //   addAddressBloc
  //     ..add(UpdateFieldDataEvent(
  //         addAddressFields: AddAddressFields.addressLine2, value: "123"));
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //   addAddressBloc
  //     ..add(UpdateFieldDataEvent(
  //         addAddressFields: AddAddressFields.addressLine3, value: "123"));
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //   addAddressBloc
  //     ..add(UpdateFieldDataEvent(
  //         addAddressFields: AddAddressFields.cityVillage, value: "123"));
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //   addAddressBloc
  //     ..add(UpdateFieldDataEvent(
  //         addAddressFields: AddAddressFields.taluka, value: "123"));
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //   addAddressBloc
  //     ..add(UpdateFieldDataEvent(
  //         addAddressFields: AddAddressFields.district, value: "123"));
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //   addAddressBloc
  //     ..add(UpdateFieldDataEvent(
  //         addAddressFields: AddAddressFields.state, value: "123"));
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //   expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
  //   expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
  //       findsOneWidget);
  // });

  testWidgets("Add Address Update Valid Pincode Event ",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345678",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc
      ..add(UpdatePinCodeEvent(
          pinCode: "135001", isPinCodeSelected: true, pinCodeError: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);
  });

  testWidgets("Add Address Search Zip code Event ",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        addAddressApi: mockAddAddressApi,
        customerContactDetailsRepository: customerContactDetailsRepository,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345678",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.searchZipCode(searchString: "135001");

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);
  });

  testWidgets("Add Address Update Not Valid Pincode Event ",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "123456789",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );
    addAddressBloc
      ..add(UpdatePinCodeEvent(
          pinCode: "13500", isPinCodeSelected: false, pinCodeError: true));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);
  });

  testWidgets("Add Address PinCode Not Valid and Less than 3  Event ",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();
    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc
      ..add(UpdatePinCodeEvent(
          pinCode: "13", isPinCodeSelected: true, pinCodeError: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);
  });

  testWidgets("Add Address click on Submit Success",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine1, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine2, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine3, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(UpdatePinCodeEvent(
        pinCode: "135002", isPinCodeSelected: true, pinCodeError: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    final submitButton = find.byType(FilledButtonWidget).first;
    expect(submitButton, findsOneWidget);
    await tester.tap(submitButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Address click on Submit Failure",
      (WidgetTester tester) async {
    final MockAddAddressApiFailure mockAddAddressApi =
        MockAddAddressApiFailure();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine1, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine2, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine3, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(UpdatePinCodeEvent(
        pinCode: "135002", isPinCodeSelected: true, pinCodeError: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    final submitButton = find.byType(FilledButtonWidget).first;
    expect(submitButton, findsOneWidget);
    await tester.tap(submitButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.failureSnakbar), findsOneWidget);
  });

  testWidgets("Add Address click on Back Button with data",
      (WidgetTester tester) async {
    final MockAddAddressApiFailure mockAddAddressApi =
        MockAddAddressApiFailure();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine1, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine2, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine3, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(UpdatePinCodeEvent(
        pinCode: "135002", isPinCodeSelected: true, pinCodeError: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    final backIcon = find.byIcon(FOSIcons.back_icon).first;
    expect(backIcon, findsOneWidget);
    await tester.tap(backIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Address click on Back Button Without Data",
      (WidgetTester tester) async {
    final MockAddAddressApiFailure mockAddAddressApi =
        MockAddAddressApiFailure();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    final backIcon = find.byIcon(FOSIcons.back_icon).first;
    expect(backIcon, findsOneWidget);
    await tester.tap(backIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Add Address locate from map Pin Code Found in master DB with cities",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(LocateFromMapEvent(
        city: "YamunaNagar",
        district: "YamunaNagar",
        latitude: 0,
        longitude: 0,
        state: "Haryana",
        addressLine1: "Test1",
        addressLine2: "Test1",
        addressLine3: "Test",
        fullAddress: "Test 123",
        pinCode: "135002"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Address locate from map Pin Code Not Valid",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnectorDataNotFound());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(LocateFromMapEvent(
        city: "YamunaNagar",
        district: "YamunaNagar",
        latitude: 0,
        longitude: 0,
        state: "Haryana",
        addressLine1: "Test1",
        addressLine2: "Test1",
        addressLine3: "Test",
        fullAddress: "Test 123",
        pinCode: "135002"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Add Address locate from map Pin Code Multiple Cities and Single Taluks",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector:
            MockMasterDatabaseConnectorDataMultipleCities());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(LocateFromMapEvent(
        city: "YamunaNagar",
        district: "YamunaNagar",
        latitude: 0,
        longitude: 0,
        state: "Haryana",
        addressLine1: "Test1",
        addressLine2: "Test1",
        addressLine3: "Test",
        fullAddress: "Test 123",
        pinCode: "135002"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Add Address locate from map Pin Code Single Cities and Multiple Taluks",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector:
            MockMasterDatabaseConnectorDataSingleCityMultipleTalukas());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(LocateFromMapEvent(
        city: "YamunaNagar",
        district: "YamunaNagar",
        latitude: 0,
        longitude: 0,
        state: "Haryana",
        addressLine1: "Test1",
        addressLine2: "Test1",
        addressLine3: "Test",
        fullAddress: "Test 123",
        pinCode: "135002"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Address locate from map update city event",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector:
            MockMasterDatabaseConnectorDataMultipleCities());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(LocateFromMapEvent(
        city: "YamunaNagar",
        district: "YamunaNagar",
        latitude: 0,
        longitude: 0,
        state: "Haryana",
        addressLine1: "Test1",
        addressLine2: "Test1",
        addressLine3: "Test",
        fullAddress: "Test 123",
        pinCode: "135002"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(UpdateCityEvent(pinCode: "135002", cityName: "Erode"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Address locate from map and do chnages on address",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
            customerContactDetailsApi: mockContactDetailsApi,
            networkInfo: MockNetWorkConnectivity());

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector:
            MockMasterDatabaseConnectorDataMultipleCities());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(LocateFromMapEvent(
        city: "YamunaNagar",
        district: "YamunaNagar",
        latitude: 0,
        longitude: 0,
        state: "Haryana",
        addressLine1: "Test1",
        addressLine2: "Test1",
        addressLine3: "Test",
        fullAddress: "Test 123",
        pinCode: "135002"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(UpdateFieldDataEvent(
        addAddressFields: AddAddressFields.addressLine1, value: "test2"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Address click on Submit Success - network failure",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailsApi mockContactDetailsApi = MockContactDetailsApi();

    final MockNetworkConnectivity mockNetworkConnectivity =
        MockNetworkConnectivity();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
      customerContactDetailsApi: mockContactDetailsApi,
      networkInfo: mockNetworkConnectivity,
    );

    when(() => mockNetworkConnectivity.isConnected())
        .thenAnswer((_) => Future.value(false));

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine1, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine2, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine3, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(UpdatePinCodeEvent(
        pinCode: "135002", isPinCodeSelected: true, pinCodeError: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    final submitButton = find.byType(FilledButtonWidget).first;
    expect(submitButton, findsOneWidget);
    await tester.tap(submitButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Address click on Submit Success - api error",
      (WidgetTester tester) async {
    final MockAddAddressApi mockAddAddressApi = MockAddAddressApi();

    final MockContactDetailFailuresApi mockContactDetailsApi =
        MockContactDetailFailuresApi();

    CustomerContactDetailsRepository customerContactDetailsRepository =
        CustomerContactDetailsRepositoryImpl(
      customerContactDetailsApi: mockContactDetailsApi,
      networkInfo: MockNetWorkConnectivity(),
    );

    final AddAddressRepository addAddressRepository = AddAddressRepositoryImpl(
        networkInfo: MockNetWorkConnectivity(),
        customerContactDetailsRepository: customerContactDetailsRepository,
        addAddressApi: mockAddAddressApi,
        allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
        masterDatabaseConnector: MockMasterDatabaseConnector());

    final AddAddressBloc addAddressBloc = AddAddressBloc(
      addAddressRepository: addAddressRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressBloc>(
        create: (_) => addAddressBloc,
        child: AddAdressView(
          addressType: "Correspondence Address",
          phoneNumber: "12345666",
          hpaNumber: "12345678",
          clusterId: "",
          email: "",
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine1, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine2, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc
      ..add(UpdateFieldDataEvent(
          addAddressFields: AddAddressFields.addressLine3, value: "test"));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(UpdatePinCodeEvent(
        pinCode: "135002", isPinCodeSelected: true, pinCodeError: false));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.addAddressFieldContainer),
        findsOneWidget);

    final submitButton = find.byType(FilledButtonWidget).first;
    expect(submitButton, findsOneWidget);
    await tester.tap(submitButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(SubmitButtonEvent(
        hpaNumber: "12345678",
        phoneNumber: "123456789",
        clusterId: "",
        email: "",
        addressType: "Correspondence Address"));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });
}
