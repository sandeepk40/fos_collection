import "package:database/master/master_database_connector.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/no_data_found_widget.dart";
import "package:fos_collection/features/nach/data/data_source/get_bank_accounts_api.dart";
import "package:fos_collection/features/nach/data/repository_impl/add_bank_account_repository_impl.dart";
import "package:fos_collection/features/nach/data/repository_impl/bank_accounts_repository_impl.dart";
import "package:fos_collection/features/nach/data/repository_impl/participating_bank_list_repository_impl.dart";
import "package:fos_collection/features/nach/data/repository_impl/penny_drop_repository_impl.dart";
import "package:fos_collection/features/nach/domain/repository/penny_drop_repository.dart";
import "package:fos_collection/features/nach/nach_widget_keys.dart";
import "package:fos_collection/features/nach/presentation/bloc/select_bank_account_bloc.dart";
import "package:fos_collection/features/nach/presentation/bloc/select_bank_account_event.dart";
import "package:fos_collection/features/nach/presentation/bloc/select_bank_account_state.dart";
import "package:fos_collection/features/nach/presentation/ui/components/add_contact_bottom_sheet.dart";
import "package:fos_collection/features/nach/presentation/ui/components/bank_account_widget.dart";
import "package:fos_collection/features/nach/presentation/ui/components/nach_status_dialog_widget.dart";
import "package:fos_collection/features/nach/presentation/ui/select_bank_account_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../../mock_data/mock_bank_account_remote_data_source.dart";

class MockGetBankAccountsApi extends Mock implements GetBankAccountsApi {}

class MockAMasterDatabaseConnector extends Mock
    implements MasterDatabaseConnector {}

class MockPennyDropRepository extends Mock implements PennyDropRepository {}

void main() {
  late BankDetailsRepositoryImpl bankDetailsRepositoryImpl;
  late AddBankAccountRepositoryImpl addBankAccountRepositoryImpl;
  late ParticipatingBankListRepositoryImpl participatingBankListRepositoryImpl;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockAMasterDatabaseConnector mockAMasterDatabaseConnector;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockAMasterDatabaseConnector = MockAMasterDatabaseConnector();
  });

  testWidgets("Select bank account Screen with Data",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);

    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(SelectBankAccountView), findsWidgets);
  });

  testWidgets("Select bank account Screen with onTap Add account button  ",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);

    final button = find.byType(OutlinedButtonWidget);
    expect(button, findsOneWidget);
    //tap on Add account Button
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(AddContactBottomSheet), findsOneWidget);
  });

  testWidgets("Select bank account Screen with onTap Proceed button  ",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    MockVerifyBankAccountsSuccessApi mockVerifyBankAccountsSuccessApi =
        MockVerifyBankAccountsSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    PennyDropRepositoryImpl pennyDropRepositoryImpl = PennyDropRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      pennyDropApi: mockVerifyBankAccountsSuccessApi,
    );

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: pennyDropRepositoryImpl,
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);

    final proceedButton = find.text("Proceed").first;
    expect(proceedButton, findsOneWidget);
    selectBankAccountBloc.emit(SelectBankAccountState(
        selectAccountIndex: 1,
        selectedAccount: getBankAccountsList().accountList.first.accountNumber,
        selectBankAccountListEntity: getBankAccountsList(),
        status: SelectBankAccountStatus.success));
    await tester.pumpWidget(widget);
    await tester.tap(proceedButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));

    expect(find.byType(NACHStatusDialogWidget), findsOneWidget);
  });

  testWidgets("Select bank account Screen On Select bank account  ",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);
    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();
  });

  testWidgets("Select bank account Screen and on tapped edit button  ",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessEditApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessEditApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(BankAccountWidget).last, findsOneWidget);
    await tester.pumpAndSettle();

    final editIcon = find.byIcon(FOSIcons.edit_icon);
    expect(editIcon, findsOneWidget);
    await tester.tap(editIcon);
    await tester.pumpAndSettle();

    final typeOfCustomerDropDown =
        find.byKey(NachWidgetKeys.typeOfCustomerDropDownVKey);
    expect(typeOfCustomerDropDown, findsOneWidget);
    await tester.tap(typeOfCustomerDropDown);
    await tester.pumpAndSettle();

    final typeOfCustomerDropDownItem = find.text("Borrower").last;
    await tester.tap(typeOfCustomerDropDownItem);
    await tester.pumpAndSettle();

    final dropDown = find.byKey(NachWidgetKeys.accountTypeDropDownVKey);
    expect(dropDown, findsOneWidget);
    await tester.tap(dropDown);
    await tester.pumpAndSettle();

    final dropdownItem = find.text("Savings").last;
    await tester.tap(dropdownItem);
    await tester.pumpAndSettle();

    final clearIcon = find.byIcon(FOSIcons.close);
    expect(clearIcon, findsOneWidget);
    await tester.tap(clearIcon);
    await tester.pumpAndSettle();
  });

  testWidgets("Select bank account Screen On Tap Participating bank list  ",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);
    final button = find.text("Participating banks list - E-nach/E-mandate/UPI");
    expect(button, findsOneWidget);
    //tap on Proceed Button
    await tester.tap(button);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Add bank account bottom sheet select type of customer/select account type/clear values",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);
    final button = find.byType(OutlinedButtonWidget).first;
    expect(button, findsOneWidget);
    //tap on Add account Button
    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final typeOfCustomerDropDown =
        find.byKey(NachWidgetKeys.typeOfCustomerDropDownVKey);
    expect(typeOfCustomerDropDown, findsOneWidget);
    await tester.tap(typeOfCustomerDropDown);
    await tester.pumpAndSettle();

    final typeOfCustomerDropDownItem = find.text("Borrower").last;
    await tester.tap(typeOfCustomerDropDownItem);
    await tester.pumpAndSettle();

    final dropDown = find.byKey(NachWidgetKeys.accountTypeDropDownVKey);
    expect(dropDown, findsOneWidget);
    await tester.tap(dropDown);
    await tester.pumpAndSettle();

    final dropdownItem = find.text("Savings").last;
    await tester.tap(dropdownItem);
    await tester.pumpAndSettle();

    final clearIcon = find.byIcon(FOSIcons.close);
    expect(clearIcon, findsOneWidget);
    await tester.tap(clearIcon);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Add bank account bottom sheet Ifsc code/Confirm Text/account number/confirm account number",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);
    final button = find.byType(OutlinedButtonWidget).first;
    expect(button, findsOneWidget);
    //tap on Add account Button
    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    var ifscCodeText = find.byKey(NachWidgetKeys.ifscCodeVKey);
    await tester.enterText(ifscCodeText, "UTIB0000037");
    expect(find.text("UTIB0000037"), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final confirmButton = find.text("Confirm");
    expect(confirmButton, findsOneWidget);
    await tester.tap(confirmButton);
    await tester.pumpAndSettle();

    var ifscCodeTextInvalid = find.byKey(NachWidgetKeys.ifscCodeVKey);
    await tester.enterText(ifscCodeTextInvalid, "UTIB00000");
    expect(find.text("UTIB00000"), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    var accountNumberText = find.byKey(NachWidgetKeys.accountNumberKey);
    await tester.enterText(accountNumberText, "123456789012345");
    expect(find.text("123456789012345"), findsOneWidget);

    var confirmAccountNumberText =
        find.byKey(NachWidgetKeys.confirmAccountNumberKey);
    await tester.enterText(confirmAccountNumberText, "123456789012344");
    expect(find.text("123456789012344"), findsOneWidget);

    var accountNumberExistText = find.byKey(NachWidgetKeys.accountNumberKey);
    await tester.enterText(accountNumberExistText, "1234567890123455");
    expect(find.text("1234567890123455"), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Add bank account bottom sheet account number exists already",
          (WidgetTester tester) async {
        MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

        MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

        MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

        bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          getBankAccountsApi: mockGetBankAccountsSuccessApi,
        );
        addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            masterDatabaseConnector: mockAMasterDatabaseConnector,
            addBankAccountApi: mockAddBankAccountSuccessApi);

        participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            participatingBankListApi: mockParticipatingBankListSuccessApi);
        final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
            bankAccountsRepository: bankDetailsRepositoryImpl,
            addBankAccountRepository: addBankAccountRepositoryImpl,
            pennyDropRepository: MockPennyDropRepository(),
            participatingBankListRepository: participatingBankListRepositoryImpl);

        mockNavigatorObserver = MockNavigatorObserver();

        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<SelectBankAccountBloc>(
            create: (_) => selectBankAccountBloc
              ..add(SelectBankAccountInitialEvent(
                  hpaNumber: "1222222",
                  isIndividual: true,
                  borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
            child: SelectBankAccountView(
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
            ),
          ),
        );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));

        expect(find.byType(SelectBankAccountView), findsWidgets);
        final button = find.byType(OutlinedButtonWidget).first;
        expect(button, findsOneWidget);
        //tap on Add account Button
        await tester.tap(button);
        await tester.pumpAndSettle();
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));


        var accountNumberText = find.byKey(NachWidgetKeys.accountNumberKey).first;
        await tester.enterText(accountNumberText, "1234567890123457");
        expect(find.text("1234567890123457").first, findsOneWidget);

        var confirmAccountNumberText =
        find.byKey(NachWidgetKeys.confirmAccountNumberKey);
        await tester.enterText(confirmAccountNumberText, "1234567890123457");
        expect(find.text("1234567890123457").first, findsOneWidget);
      });

  testWidgets("Add bank account bottom sheet Ifsc code Empty",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);
    final button = find.byType(OutlinedButtonWidget).first;
    expect(button, findsOneWidget);
    //tap on Add account Button
    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    var ifscCodeText = find.byKey(NachWidgetKeys.ifscCodeVKey);
    await tester.enterText(ifscCodeText, " ");
    expect(find.text(" "), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Add bank account bottom sheet Ifsc code Length Miss match",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);
    final button = find.byType(OutlinedButtonWidget).first;
    expect(button, findsOneWidget);
    //tap on Add account Button
    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    var ifscCodeText = find.byKey(NachWidgetKeys.ifscCodeVKey);
    await tester.enterText(ifscCodeText, "UTIB00037");
    expect(find.text("UTIB00037"), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final confirmButton = find.text("Confirm");
    expect(confirmButton, findsOneWidget);
    await tester.tap(confirmButton);
    await tester.pumpAndSettle();
  });

  testWidgets("Add bank account bottom sheet Save button",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);
    final button = find.byType(OutlinedButtonWidget).first;
    expect(button, findsOneWidget);
    //tap on Add account Button
    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final saveButton = find.text("Save").first;
    expect(saveButton, findsOneWidget);
    selectBankAccountBloc.emit(SelectBankAccountState(
        isSubmittable: true,
        status: SelectBankAccountStatus.showAddAccountBottomSheet));
    await tester.pumpWidget(widget);
    await tester.tap(saveButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));
  });

  testWidgets("Add bank account bottom sheet Save button With Failure Response",
      (WidgetTester tester) async {
    MockGetBankAccountsSuccessApi mockGetBankAccountsSuccessApi =
        MockGetBankAccountsSuccessApi();

    MockAddBankAccountFailureApi mockAddBankAccountFailureApi =
        MockAddBankAccountFailureApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountFailureApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);

    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        participatingBankListRepository: participatingBankListRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository());

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(SelectBankAccountView), findsWidgets);
    final button = find.byType(OutlinedButtonWidget).first;
    expect(button, findsOneWidget);
    //tap on Add account Button
    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final saveButton = find.text("Save").first;
    expect(saveButton, findsOneWidget);
    selectBankAccountBloc.emit(SelectBankAccountState(
        isSubmittable: true,
        status: SelectBankAccountStatus.showAddAccountBottomSheet));
    await tester.pumpWidget(widget);
    await tester.tap(saveButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));
  });

  testWidgets("Select bank account Screen with PennyDrop Dailog  ",
      (WidgetTester tester) async {
    MockVerifyBankAccountsSuccessApi mockVerifyBankAccountsSuccessApi =
        MockVerifyBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: MockGetBankAccountsSuccessApi(),
    );
    PennyDropRepositoryImpl pennyDropRepositoryImpl = PennyDropRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      pennyDropApi: mockVerifyBankAccountsSuccessApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: pennyDropRepositoryImpl,
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    selectBankAccountBloc.emit(SelectBankAccountState(
        nameMatchResponseEntity: getBankAccountStatusResponseEntity(),
        status: SelectBankAccountStatus.pennyDropNameMatchSuccess));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(NACHStatusDialogWidget), findsOneWidget);

    final closeIcon = find.byIcon(Icons.close).first;
    expect(closeIcon, findsOneWidget);
    await tester.tap(closeIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));
  });

  testWidgets(
      "Select bank account Screen with PennyDrop Dailog With Change account ",
      (WidgetTester tester) async {
    MockVerifyBankAccountsSuccessApi mockVerifyBankAccountsSuccessApi =
        MockVerifyBankAccountsSuccessApi();

    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: MockGetBankAccountsSuccessApi(),
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);
    PennyDropRepositoryImpl pennyDropRepositoryImpl = PennyDropRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      pennyDropApi: mockVerifyBankAccountsSuccessApi,
    );

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: pennyDropRepositoryImpl,
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    selectBankAccountBloc.emit(SelectBankAccountState(
        nameMatchResponseEntity: getBankAccountStatusResponseEntity(),
        status: SelectBankAccountStatus.pennyDropNameMatchSuccess));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(NACHStatusDialogWidget), findsOneWidget);

    final changeAccountButton = find.text("Change account").first;
    expect(changeAccountButton, findsOneWidget);
    await tester.tap(changeAccountButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));
  });

  testWidgets("Select bank account Screen success Empty List resp",
      (WidgetTester tester) async {
    final MockGetBankAccountsNoResponseApi mockGetBankAccountsNoResponseApi =
        MockGetBankAccountsNoResponseApi();
    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsNoResponseApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(NoDataFoundWidget), findsOneWidget);
  });

  testWidgets("Select bank account Screen api failure",
      (WidgetTester tester) async {
    final MockGetBankAccountsFailureApi mockGetBankAccountsFailureApi =
        MockGetBankAccountsFailureApi();
    MockAddBankAccountSuccessApi mockAddBankAccountSuccessApi =
        MockAddBankAccountSuccessApi();

    MockParticipatingBankListSuccessApi mockParticipatingBankListSuccessApi =
        MockParticipatingBankListSuccessApi();

    bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getBankAccountsApi: mockGetBankAccountsFailureApi,
    );
    addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        masterDatabaseConnector: mockAMasterDatabaseConnector,
        addBankAccountApi: mockAddBankAccountSuccessApi);

    participatingBankListRepositoryImpl = ParticipatingBankListRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        participatingBankListApi: mockParticipatingBankListSuccessApi);
    final SelectBankAccountBloc selectBankAccountBloc = SelectBankAccountBloc(
        bankAccountsRepository: bankDetailsRepositoryImpl,
        addBankAccountRepository: addBankAccountRepositoryImpl,
        pennyDropRepository: MockPennyDropRepository(),
        participatingBankListRepository: participatingBankListRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<SelectBankAccountBloc>(
        create: (_) => selectBankAccountBloc
          ..add(SelectBankAccountInitialEvent(
              hpaNumber: "1222222",
              isIndividual: true,
              borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap())),
        child: SelectBankAccountView(
          borrowerCoBorrowersMap: getBorrowerAndCoBorrowerMap(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.text("Technical error occurred"), findsWidgets);
  });
}
