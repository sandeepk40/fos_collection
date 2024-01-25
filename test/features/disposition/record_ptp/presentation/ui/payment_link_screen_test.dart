import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
  });
/*
  testWidgets("Allocated Accounts - Listing Page with Data",
          (WidgetTester tester) async {
        final RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl =
        RecordPtpMomRepositoryImpl(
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

        //ChipFilterWidget
        expect(find.byType(ChipFilterWidget), findsWidgets);
      });*/
}
