import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import "package:fos_collection/features/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:fos_collection/features/account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "package:fos_collection/features/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/allocated_accounts/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "package:fos_collection/features/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "package:fos_collection/features/allocated_accounts/presentation/ui/components/chip_filter_widget.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../mock_data/mock_allocated_accounts_remote_data_source.dart";

void main() {
  late AllocatedAccountsRepository accountListingRepository;
  late AllocatedAccountsFiltersRepository filterRepository;
  late AllocatedAccountsFiltersRemoteDataSource filterApi;
  late AllocatedAccountsFiltersRepositoryImpl filterRepositoryImpl;
  late MockAllocatedAccountsFiltersDbDataSource mockFiltersDbDataSource;
  late MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    filterApi = MockAllocatedAccountsFiltersRemoteDataSource();
    mockFiltersDbDataSource = MockAllocatedAccountsFiltersDbDataSource();
    mockAllocatedAccountsDbSource = MockAllocatedAccountsDbSource();
    filterRepositoryImpl = AllocatedAccountsFiltersRepositoryImpl(
        filterApi, mockFiltersDbDataSource);
  });

  testWidgets('Allocated Accounts - Listing Page with Data',
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc =
        AllocatedAccountsBloc(accountsRepositoryImpl, filterRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: const AllocatedAccountsView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    //await tester.pumpAndSettle(const Duration(milliseconds: 300));

    //ChipFilterWidget
    expect(find.byType(ChipFilterWidget), findsWidgets);
  });
  testWidgets('Allocated Accounts - Listing Page with No Data',
      (WidgetTester tester) async {
    final MockAllocatedAccountNoResponseApi mockAllocatedAccountsApi =
        MockAllocatedAccountNoResponseApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountsApi,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc =
        AllocatedAccountsBloc(accountsRepositoryImpl, filterRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: const AllocatedAccountsView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.pumpAndSettle(const Duration(milliseconds: 200));

    //ChipFilterWidget
    expect(find.byKey(Key("no_data_found")), findsOneWidget);
    //expect(find.byText(ChipFilterWidget),findsWidgets);
  });
  testWidgets('Allocated Accounts - Listing Page - Collection Chip Tapped',
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc =
        AllocatedAccountsBloc(accountsRepositoryImpl, filterRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: const AllocatedAccountsView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
    //ChipFilterWidget
    expect(find.byType(ChipFilterWidget), findsWidgets);
    await tester.tap(find.text("Open PTP"));
    await tester.pumpAndSettle();
    //TODO Check result and count
    expect(find.byType(ChipFilterWidget), findsWidgets);
    expect(find.text("1"), findsOneWidget);
    await tester.tap(find.text("Broken PTP"));
    await tester.pumpAndSettle();
    expect(find.text("2"), findsOneWidget);
  });

  testWidgets('Allocated Accounts - Search Page', (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc =
        AllocatedAccountsBloc(accountsRepositoryImpl, filterRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: const AllocatedAccountsView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final searchControl = find.byKey(Key("main_search_key"));
    expect(searchControl, findsOneWidget);
    await tester.tap(searchControl);
    await tester.pumpAndSettle();
    final searchText =
        find.byKey(Key(AllocatedAccountsConstants.kSearchWidgetXIconKey));
    expect(searchText, findsOneWidget);
    await tester.enterText(find.byType(TextField), '12345');
    await tester.pumpAndSettle();
    final searchKey =
        find.byKey(Key(AllocatedAccountsConstants.kSearchWidgetSearchIconKey));
    expect(searchKey, findsOneWidget);
    await tester.tap(searchKey);
    await tester.pumpAndSettle();

    //ChipFilterWidget
    expect(find.byKey(Key("search_results_key")), findsOneWidget);
  });
}
