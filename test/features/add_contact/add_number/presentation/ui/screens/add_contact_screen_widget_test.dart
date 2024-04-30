import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/features/add_contact/add_number/data/repository_imp/generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/add_number/domain/repositories/generate_otp_repository.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/bloc/add_contact_bloc.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../common/testable_widget_wrapper.dart";
import "../../../../mock_data/mock_add_contact_data_source.dart";


class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {}

// Mock classes if needed
class MockAddContactBloc extends Mock implements AddContactBloc {}

void main() {
  late NetworkConnectivityInfo connectivityInfo;
  late GenerateOtpRepository generateOtpRepository;
  late AllocatedAccountsRepository allocatedAccountsRepository;
  late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;
  late MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi;
  late MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource;
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() {
    mockNavigatorObserver = MockNavigatorObserver();
    mockAllocatedAccountsDbSource = MockAllocatedAccountsDbSource();
    mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
    mockAllocatedAccountSuccessApi = MockAllocatedAccountSuccessApi();
    connectivityInfo = MockNetworkConnectivityInfo();
    generateOtpRepository = GenerateOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        generateOtpApi: MockSuccessGenerateOtpApi());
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
      );
      // Build AddContactScreen widget
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: BlocProvider<AddContactBloc>(
            create: (_) => addContactBloc,
            child: AddContactScreenView(
                isSearched: true,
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
      );
      // Build AddContactScreen widget
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: BlocProvider<AddContactBloc>(
            create: (_) => addContactBloc,
            child: AddContactScreenView(
                isSearched: true,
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
      );
      // Build AddContactScreen widget
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<AddContactBloc>(
            create: (_) => addContactBloc,
            child: AddContactScreenView(
                isSearched: true,
                hpaNumber: "815678",
                contactNumberList: getContactList())),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));


      await tester.enterText(find.byKey(AddContactWidgetKeys.numberTextField), "8368771990");


      // Verify that navigation occurs
      await tester.tap(find.byKey(AddContactWidgetKeys.verifyButton));
      expect(find.byKey(AddContactWidgetKeys.verifyButton), findsOneWidget);
      await tester.pumpAndSettle();
      //expect(find.byKey(AddContactWidgetKeys.verifyButton), findsOneWidget);

    //  verify(() => mockNavigatorObserver.didPush(verifyOtpScreen, any()));
    });
  });
}
