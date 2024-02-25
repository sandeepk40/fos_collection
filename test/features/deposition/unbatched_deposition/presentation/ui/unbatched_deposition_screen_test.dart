import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/deposition/common/components/chip_filter_list_widget.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/create_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/unbatched_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/create_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/unbatched_deposition_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_unbatched_deposition_api.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";

class MockUnBatchedDepositionApi extends Mock
    implements UnBatchedDepositionApi {}

class MockCreatePayInSlipApi extends Mock implements CreatePayInSlipApi {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

void main() {
  late MockUnBatchedDepositionApi mockUnBatchedDepositionApi;
  late MockCreatePayInSlipApi mockCreatePayInSlipApi;
  late DepositionRepositoryImpl depositionRepositoryImpl;
  late CreatePayInSlipRepositoryImpl createPayInSlipRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockUnbatchedDepositionActions mockActions;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockUnBatchedDepositionApi = MockUnBatchedDepositionApi();
    mockCreatePayInSlipApi = MockCreatePayInSlipApi();
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockActions = MockUnbatchedDepositionActions();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
  });

  Widget makeTestableWidget({Widget? child, required DepositionBloc bloc}) {
    return BlocProvider<DepositionBloc>(
      create: (context) => bloc,
      child: MaterialApp(home: child),
    );
  }

  testWidgets("Un Batched list View with Data", (WidgetTester tester) async {
    final MockUnBatchedDepositionSuccessApi mockUnBatchedDepositionSuccessApi =
        MockUnBatchedDepositionSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      unBatchedDepositionApi: mockUnBatchedDepositionSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
      depositionRepositoryImpl,
      createPayInSlipRepositoryImpl,
      mockUserLocationDbDataSourceImpl,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: UnBatchedDepositionScreen(
          actions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    //UnBatchedDepositionScreen
    expect(find.byType(UnBatchedDepositionScreen), findsWidgets);
    expect(find.byType(CustomChipFilterListWidget), findsWidgets);

//TODO - SANJAY FIX Below commented lines
//     await tester.tap(find.byType(kebabMenuButton));
//     await tester.pumpAndSettle();
//     await tester.tap(find.text("Helpdesk"));
//     await tester.pumpAndSettle();
//     verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
  });
}
