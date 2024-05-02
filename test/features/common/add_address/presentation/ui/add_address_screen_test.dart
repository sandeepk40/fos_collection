import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/dialog_box/custom_dialog_box_widget.dart";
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

import "../../../testable_widget_wrapper.dart";
import "../../mock_data/mock_add_address_datasource.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void checkNetwork() {
  MethodChannel("dev.fluttercommunity.plus/connectivity")
      .setMockMethodCallHandler((MethodCall methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });

  MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo")
      .setMockMethodCallHandler((MethodCall methodCall) async {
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
}
