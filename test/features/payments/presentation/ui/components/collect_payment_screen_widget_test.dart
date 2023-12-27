import "package:database/master/master_database_connector_impl.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/search_widget_component.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/file_handler.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/outbound/data/datasource/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/payment_link_screen.dart";
import "package:fos_collection/features/payment/data/repository_impl/payment_repository_impl.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/collect_payment_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../mock_data/mock_collect_payment_remote_data_source.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {}

class MockPTPMOMMasterDataApi extends Mock implements PTPMOMMasterDataApi {}

class MockFileHandler extends Mock implements FileHandler {}

class MockRealm extends Mock implements Realm {}

class MockMasterDatabaseConnectorImpl extends Mock
    implements MasterDatabaseConnectorImpl {}

void main() {
  late PaymentRepositoryImpl paymentRepositoryImpl;
  late RecordPtpMomRepositoryImpl recordPtpRepositoryImpl;
  late RecordPtpEntity recordPtpEntity;
  late MockRecordPtpApi mockRecordPtpApi;
  late MockCollectPaymentApi mockCollectPaymentApi;
  late MockPTPMOMMasterDataApi mockPTPMOMMasterDataApi;

  late MockAccountDetailsApi mockAccountDetailsApi;
  late MockFileHandler mockFileHandler;
  late OutboundSyncEventDBSource dataSource;
  late PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl;
  late PTPMOMMasterDataDBSource ptpmomMasterDataDBSource;
  late MockRealm mockRealm;
  late MockMasterDatabaseConnectorImpl mockMasterDatabaseConnectorImpl;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockCollectPaymentApi = MockCollectPaymentApi();
    mockRecordPtpApi = MockRecordPtpApi();
    mockAccountDetailsApi = MockAccountDetailsApi();
    mockPTPMOMMasterDataApi = MockPTPMOMMasterDataApi();
    mockFileHandler = MockFileHandler();
    mockRealm = MockRealm();
    mockMasterDatabaseConnectorImpl = MockMasterDatabaseConnectorImpl();
    dataSource = OutboundSyncEventDBSourceImpl(realm: mockRealm);
    ptpmomMasterDataDBSource = PTPMOMMasterDataDBSourceImpl(realm: mockRealm);
    ptpmomMasterDataRepositoryImpl = PTPMOMMasterDataRepositoryImpl(
        dataSource: ptpmomMasterDataDBSource,
        networkInfo: MockNetworkConnectivityInfo(),
        ptpMomMasterDataApi: mockPTPMOMMasterDataApi);
    paymentRepositoryImpl = PaymentRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        paymentApi: mockCollectPaymentApi,
        dataSource: dataSource,
        recordPtpApi: mockRecordPtpApi,
        masterDataRepository: ptpmomMasterDataRepositoryImpl,
        masterDatabaseConnector: mockMasterDatabaseConnectorImpl);
    recordPtpRepositoryImpl = RecordPtpMomRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      accountDetailsApi: mockAccountDetailsApi,
      fileHandler: mockFileHandler,
      recordPtpMomApi: mockRecordPtpApi,
      dataSource: dataSource,
    );
    recordPtpEntity = RecordPtpEntity();
    recordPtpEntity.allocatedAccountEntity =
        AllocatedAccountEntity(totalOverdue: 1000.00, accountType: kAutofin);
    recordPtpEntity.selectSubDispositionEntity =
        SubDispositionDataOfflineModelEntity(
            "Customer not answering call", "CNC_NT_ANS_CALL", "Call");
  });

  testWidgets("Collect Payment Screen - Initial Setup",
      (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        recordPtpMomRepository: recordPtpRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(SearchWidgetComponent), findsOneWidget);
  });

  testWidgets("Collect Payment Screen - PaymentOverDueInfoTappedEvent",
      (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        recordPtpMomRepository: recordPtpRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byIcon(FOSIcons.info_blue), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(OverDueDetailWidget), findsOneWidget);
  });

  testWidgets("Collect Payment Screen - TransactionListEvent Add",
      (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        recordPtpMomRepository: recordPtpRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(
        find.byKey(ValueKey("addNewDenominationItem"), skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.text(kTransactionType), findsWidgets);
  });

  testWidgets("Collect Payment Screen - TransactionListEvent delete confirmation alert",
      (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        recordPtpMomRepository: recordPtpRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    await tester.tap(
        find.byKey(ValueKey("addNewDenominationItem"), skipOffstage: false));
    await tester.pumpAndSettle();
    await tester
        .tap(find.byKey(ValueKey("k_delete_button"), skipOffstage: false));
    await tester.pumpAndSettle();
    expect(
        find.byKey(ValueKey("k_DialogBoxWidget_OnBackPress")), findsOneWidget);
  });
}
