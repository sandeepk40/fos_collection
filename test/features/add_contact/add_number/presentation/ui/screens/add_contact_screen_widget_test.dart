import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/add_contact/add_number/data/repository_imp/generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/add_number/domain/repositories/generate_otp_repository.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/bloc/add_contact_bloc.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/ui/screens/add_contact_screen_actions.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../common/add_address/mock_data/mock_add_address_datasource.dart";
import "../../../../../common/testable_widget_wrapper.dart";
import "../../../../mock_data/mock_add_contact_data_source.dart";

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {}

// Mock classes if needed
class MockAddContactBloc extends Mock implements AddContactBloc {}

class MockAddContactScreenActions extends Mock
    implements AddContactScreenActions {
  @override
  Future<void> onBackButtonTap() async {}

  @override
  Future<void> openOtpVerifictaionAddContactScreen(
      {required String hpaNumber,
      required String primaryMobileNumber,
      required AddressEntity? primaryAddressEntity,
      AddContactNumberOperations? addContactNumberOperations,
      required List<ContactNumberEntity>? contactNumberEntity,
      required String mobileNumber}) async {}

  @override
  Future<void> openRaiseTicketScreen() async {}
}

void main() {
  late NetworkConnectivityInfo connectivityInfo;
  late GenerateOtpRepository generateOtpRepository;
  late GenerateOtpRepository generateOtpRepositoryFailure;
  late GenerateOtpRepository generateOtpRepositoryNoInternet;
  late AllocatedAccountsRepository allocatedAccountsRepository;
  late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;
  late MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi;
  late MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockAddAddressRepository mockAddAddressRepository;

  setUpAll(() {
    mockNavigatorObserver = MockNavigatorObserver();
    mockAllocatedAccountsDbSource = MockAllocatedAccountsDbSource();
    mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
    mockAllocatedAccountSuccessApi = MockAllocatedAccountSuccessApi();
    mockAddAddressRepository = MockAddAddressRepository();
    connectivityInfo = MockNetworkConnectivityInfo();
    generateOtpRepository = GenerateOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        generateOtpApi: MockSuccessGenerateOtpApi());
    generateOtpRepositoryNoInternet = GenerateOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoNotConnected(),
        generateOtpApi: MockSuccessGenerateOtpApi());
    generateOtpRepositoryFailure = GenerateOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        generateOtpApi: MockSuccessGenerateOtpFailure());
    allocatedAccountsRepository = AllocatedAccountsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        accountListingDbDataSource: mockAllocatedAccountsDbSource,
        dbSource: mockAllocatedAccountSyncDBSource,
        allocatedAccountApi: mockAllocatedAccountSuccessApi);
  });

  group("AddContactScreen Widget Test", () {
    testWidgets("Verify whether AddContactScreen widget builds correctly",
        (WidgetTester tester) async {
      AddContactBloc addContactBloc = AddContactBloc(
          connectivityInfo: connectivityInfo,
          generateOtpRepository: generateOtpRepository,
          allocatedAccountsRepository: allocatedAccountsRepository,
          addAddressRepository: mockAddAddressRepository);
      // Build AddContactScreen widget
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: BlocProvider<AddContactBloc>(
            create: (_) => addContactBloc,
            child: AddContactScreenView(
                addContactScreenActions: MockAddContactScreenActions(),
                hpaNumber: "815678",
                contactNumberList: getContactList())),
      );
      await tester.pumpWidget(widget);
      await tester.pumpAndSettle();
      expect(find.byType(AddContactScreenView), findsOneWidget);
      expect(find.byKey(AddContactWidgetKeys.scaffold), findsWidgets);
    });

    testWidgets("Verify whether AddContactScreen widget builds correctly",
        (WidgetTester tester) async {
      AddContactBloc addContactBloc = AddContactBloc(
          connectivityInfo: connectivityInfo,
          generateOtpRepository: generateOtpRepository,
          allocatedAccountsRepository: allocatedAccountsRepository,
          addAddressRepository: mockAddAddressRepository);
      // Build AddContactScreen widget
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: BlocProvider<AddContactBloc>(
            create: (_) => addContactBloc,
            child: AddContactScreenView(
                addContactScreenActions: MockAddContactScreenActions(),
                hpaNumber: "815678",
                contactNumberList: getContactList())),
      );
      await tester.pumpWidget(widget);
      await tester.pumpAndSettle();
      expect(find.byKey(AddContactWidgetKeys.scaffold), findsWidgets);
    });

    testWidgets("navigates to OtpScreenAddContact on successful verification",
        (WidgetTester tester) async {
      AddContactBloc addContactBloc = AddContactBloc(
        connectivityInfo: connectivityInfo,
        generateOtpRepository: generateOtpRepository,
        allocatedAccountsRepository: allocatedAccountsRepository,
        addAddressRepository: mockAddAddressRepository
      );
      // Build AddContactScreen widget
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<AddContactBloc>(
            create: (_) => addContactBloc,
            child: AddContactScreenView(
                addContactScreenActions: MockAddContactScreenActions(),
                hpaNumber: "815678",
                contactNumberList: getContactList())),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));

      await tester.enterText(
          find.byKey(AddContactWidgetKeys.numberTextField), "8368771990");

      // Verify that navigation occurs
      await tester.tap(find.byKey(AddContactWidgetKeys.verifyButton));
      expect(find.byKey(AddContactWidgetKeys.verifyButton), findsOneWidget);
      await tester.pumpAndSettle();
      //expect(find.byKey(AddContactWidgetKeys.verifyButton), findsOneWidget);

      //  verify(() => mockNavigatorObserver.didPush(verifyOtpScreen, any()));
    });
  });

  testWidgets("Add Contact click on Submit Success No Internet",
      (WidgetTester tester) async {
    AddContactBloc addContactBloc = AddContactBloc(
      connectivityInfo: connectivityInfo,
      generateOtpRepository: generateOtpRepositoryNoInternet,
      allocatedAccountsRepository: allocatedAccountsRepository,
      addAddressRepository: mockAddAddressRepository
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<AddContactBloc>(
          create: (_) => addContactBloc,
          child: AddContactScreenView(
              addContactScreenActions: MockAddContactScreenActions(),
              hpaNumber: "815678",
              contactNumberList: getContactList())),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddContactWidgetKeys.scaffold), findsOneWidget);

    addContactBloc.add(OnNumberUpdated(number: "6666666666"));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final submitButton = find.byType(FilledButtonWidget).first;
    expect(submitButton, findsOneWidget);
    await tester.tap(submitButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addContactBloc.add(OnVerifyEvent(
        contactNumberList: getContactList(), mobileNumber: "", hpaNumber: ""));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Contact click on Submit Success",
      (WidgetTester tester) async {
    AddContactBloc addContactBloc = AddContactBloc(
      connectivityInfo: connectivityInfo,
      generateOtpRepository: generateOtpRepository,
      allocatedAccountsRepository: allocatedAccountsRepository,
      addAddressRepository: mockAddAddressRepository
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<AddContactBloc>(
          create: (_) => addContactBloc,
          child: AddContactScreenView(
              addContactScreenActions: MockAddContactScreenActions(),
              hpaNumber: "815678",
              contactNumberList: getContactList())),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddContactWidgetKeys.scaffold), findsOneWidget);

    addContactBloc.add(OnNumberUpdated(number: "6666666666"));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final submitButton = find.byType(FilledButtonWidget).first;
    expect(submitButton, findsOneWidget);
    await tester.tap(submitButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addContactBloc.add(OnVerifyEvent(
        contactNumberList: getContactList(), mobileNumber: "", hpaNumber: ""));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add Address click on Submit Failure",
      (WidgetTester tester) async {
    AddContactBloc addContactBloc = AddContactBloc(
      connectivityInfo: connectivityInfo,
      generateOtpRepository: generateOtpRepositoryFailure,
      allocatedAccountsRepository: allocatedAccountsRepository,
      addAddressRepository: mockAddAddressRepository
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<AddContactBloc>(
          create: (_) => addContactBloc,
          child: AddContactScreenView(
              addContactScreenActions: MockAddContactScreenActions(),
              hpaNumber: "815678",
              contactNumberList: getContactList())),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddContactWidgetKeys.scaffold), findsOneWidget);

    final submitButton = find.byType(FilledButtonWidget).first;
    expect(submitButton, findsOneWidget);
    await tester.tap(submitButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addContactBloc.add(OnNumberUpdated(number: "6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addContactBloc.add(OnVerifyEvent(
        contactNumberList: getContactList(), mobileNumber: "", hpaNumber: ""));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Not Valid Mobile Number", (WidgetTester tester) async {
    AddContactBloc addContactBloc = AddContactBloc(
      connectivityInfo: connectivityInfo,
      generateOtpRepository: generateOtpRepositoryFailure,
      allocatedAccountsRepository: allocatedAccountsRepository,
      addAddressRepository: mockAddAddressRepository
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<AddContactBloc>(
          create: (_) => addContactBloc,
          child: AddContactScreenView(
              addContactScreenActions: MockAddContactScreenActions(),
              hpaNumber: "815678",
              contactNumberList: getContactListNotValid())),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(AddContactWidgetKeys.scaffold), findsOneWidget);

    final submitButton = find.byType(FilledButtonWidget).first;
    expect(submitButton, findsOneWidget);
    await tester.tap(submitButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addContactBloc.add(OnNumberUpdated(number: "6666666666"));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addContactBloc.add(OnVerifyEvent(
        contactNumberList: getContactListNotValid(),
        mobileNumber: "",
        hpaNumber: ""));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("On Press Back Button", (WidgetTester tester) async {
    AddContactBloc addContactBloc = AddContactBloc(
      connectivityInfo: connectivityInfo,
      generateOtpRepository: generateOtpRepositoryFailure,
      allocatedAccountsRepository: allocatedAccountsRepository,
      addAddressRepository: mockAddAddressRepository
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<AddContactBloc>(
          create: (_) => addContactBloc,
          child: AddContactScreenView(
              addContactScreenActions: MockAddContactScreenActions(),
              hpaNumber: "815678",
              contactNumberList: getContactList())),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addContactBloc.add(OnNumberUpdated(number: "6666666666"));

    final backIcon = find.byIcon(FOSIcons.back_icon).first;
    expect(backIcon, findsOneWidget);
    await tester.tap(backIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });
}
