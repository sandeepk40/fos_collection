import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/bloc/add_contact_bloc.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/verify_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/domain/repositories/verify_otp_repository.dart";
import "package:fos_collection/features/add_contact/verify_number/presentation/bloc/verify_otp_bloc.dart";
import "package:fos_collection/features/add_contact/verify_number/presentation/ui/screens/otp_screen_add_contact.dart";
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
  late VerifyOtpRepository verifyOtpRepository;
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
    verifyOtpRepository = VerifyOtpRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        verifyOtpApi: MockSuccessVerifyOtpApi());
    allocatedAccountsRepository = AllocatedAccountsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        accountListingDbDataSource: mockAllocatedAccountsDbSource,
        dbSource: mockAllocatedAccountSyncDBSource,
        allocatedAccountApi: mockAllocatedAccountSuccessApi);
  });

  group("AddContactScreen Widget Test", () {
   /* testWidgets("Verify whether AddContactScreen widget builds correctly",
        (WidgetTester tester) async {
      VerifyOtpBloc addContactBloc = VerifyOtpBloc(
        connectivityInfo: connectivityInfo,
        verifyOtpRepository: verifyOtpRepository,
      );
      // Build OtpScreenAddContact widget
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: BlocProvider<VerifyOtpBloc>(
            create: (_) => addContactBloc,
            child: OtpForAddContactScreenView(
              mobileNumber: "8368771983",
            )),
      );
      await tester.pumpWidget(widget);
      await tester.pumpAndSettle();
      expect(find.byType(OtpForAddContactScreenView), findsOneWidget);
      //  expect(find.byKey(AddContactWidgetKeys.scaffold), findsWidgets);
    });*/

    /*  testWidgets("Verify whether AddContactScreen widget builds correctly",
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
        });*/
  });
}
