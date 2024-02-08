import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/disposition/disposition_widget_keys.dart";
import "package:fos_collection/features/my_calendar/my_calendar_widget_keys.dart";
import "package:fos_collection/features/my_calendar/presentation/bloc/my_calendar_bloc.dart";
import "package:fos_collection/features/my_calendar/presentation/ui/my_calendar_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_my_calendar_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockMyCalendarActions mockMyCalendarActions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockMyCalendarActions = MockMyCalendarActions();
  });

  // testWidgets("My Calendar Screen Current Date Event",
  //     (WidgetTester tester) async {
  //   final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
  //       MockAllocatedAccountApi();
  //   final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
  //       MockAllocatedAccountsDbSource();
  //   final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
  //       MockAllocatedAccountSyncDBSource();
  //   final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
  //       AllocatedAccountsRepositoryImpl(
  //           networkInfo: MockNetworkConnectivityInfoConnected(),
  //           allocatedAccountApi: mockAllocatedAccountSuccessApi,
  //           dbSource: mockAllocatedAccountSyncDBSource,
  //           accountListingDbDataSource: mockAllocatedAccountsDbSource);
  //
  //   final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
  //       connectivityInfo: MockNetworkConnectivityInfoConnected(),
  //       accountListingRepo: accountsRepositoryImpl);
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<MyCalendarBloc>(
  //       create: (_) => myCalendarBloc,
  //       child: MyCalendarScreen(calendarScreenActions: mockMyCalendarActions),
  //     ),
  //   );
  //
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle(const Duration(milliseconds: 400));
  //   expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
  // });
}
