import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/payment/data/repository_impl/payment_repository_impl.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_entity.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_enum.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/collect_payment_screen.dart";
import "package:mocktail/mocktail.dart" as mocktail;
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_collect_payment_remote_data_source.dart";

class CollectPaymentBlocMock
    extends bloc_test.MockBloc<CollectPaymentEvent, CollectPaymentDataState>
    implements CollectPaymentBloc {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockNavigatorObserver = MockNavigatorObserver();
  });

  Widget makeTestableWidget({Widget? child, required CollectPaymentBloc bloc}) {
    return BlocProvider<CollectPaymentBloc>(
      create: (context) => bloc,
      child: MaterialApp(home: child),
    );
  }

  testWidgets("Collect Payment Screen Intial State",
      (WidgetTester tester) async {
    final RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl =
        RecordPtpMomRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );

    final PaymentRepositoryImpl paymentRepositoryImpl = PaymentRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );

    final CollectPaymentBloc accountsBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => accountsBloc,
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("renders CollectPaymentDataState State with CASH flow",
      (WidgetTester tester) async {
    final RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl =
        RecordPtpMomRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );

    final PaymentRepositoryImpl paymentRepositoryImpl = PaymentRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity: getRecordPtpEntity(type: kCash))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    // expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc.add(getCollectionFieldChangeEvent());

    final submitButton =
        find.byKey(CollectPaymentWidgetKeys.submit_button).first;
    // expect(submitButton, findsOneWidget);
  });

  testWidgets("renders CollectPaymentDataState State with Cheque flow",
      (WidgetTester tester) async {
    final RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl =
        RecordPtpMomRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );

    final PaymentRepositoryImpl paymentRepositoryImpl = PaymentRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity: getRecordPtpEntity(type: kCheque))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("renders CollectPaymentDataState State with DD flow",
      (WidgetTester tester) async {
    final RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl =
        RecordPtpMomRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );

    final PaymentRepositoryImpl paymentRepositoryImpl = PaymentRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity: getRecordPtpEntity(type: kDD))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("renders CollectPaymentDataState State with Dynamic Qr flow",
      (WidgetTester tester) async {
    final RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl =
        RecordPtpMomRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );

    final PaymentRepositoryImpl paymentRepositoryImpl = PaymentRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity: getRecordPtpEntity(type: kDynamicQR))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });
}
