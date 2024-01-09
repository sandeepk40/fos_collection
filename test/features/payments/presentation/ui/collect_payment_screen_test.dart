import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/payment/data/repository_impl/payment_repository_impl.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_entity.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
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

  //TODO FIX IT
  // testWidgets("renders CollectPaymentDataState State with CASH flow",
  //     (WidgetTester tester) async {
  //   final page = CollectPaymentScreen();
  //   final bloc = CollectPaymentBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(CollectPaymentDataState(
  //           paymentEntity: CollectionPaymentEntity(
  //               recordPtpEntity: RecordPtpEntity()
  //                 ..selectSubDispositionEntity =
  //                     SubDispositionDataOfflineModelEntity(
  //                         "Cash", "actionCode", "contactMode", 0, false, false),
  //               denominationList: [DenominationEntity("500", 20, 10000)],
  //               contactNumber: "9890473764",
  //               totalTransactionAmount: 10000.0,
  //               amountToBeReturned: 0.0,
  //               totalNoteAndCoins: 20
  //               // transactionList: [TransactionType("Installment amount", 10000, "insurance")]
  //               ),
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("payment_hpa")), findsOneWidget);
  // });

  // testWidgets(
  //     "renders CollectPaymentDataState State with CASH flow submit button",
  //     (WidgetTester tester) async {
  //   final page = CollectPaymentScreen();
  //   final bloc = CollectPaymentBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(CollectPaymentDataState(
  //           paymentEntity: CollectionPaymentEntity(
  //               recordPtpEntity: RecordPtpEntity()
  //                 ..selectSubDispositionEntity =
  //                     SubDispositionDataOfflineModelEntity(
  //                         "Cash", "actionCode", "contactMode", 0, false, false),
  //               denominationList: [DenominationEntity("500", 20, 10000)],
  //               contactNumber: "9890473764",
  //               totalTransactionAmount: 10000.0,
  //               amountToBeReturned: 0.0,
  //               totalNoteAndCoins: 20
  //               // transactionList: [TransactionType("Installment amount", 10000, "insurance")]
  //               ),
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   await tester.tap(find.byType(FilledButtonWidget).last);
  //   await tester.pump();
  //   // assert
  //   expect(find.textContaining("Submit"), findsOneWidget);
  // });

  testWidgets(
      "renders CollectPaymentDataState State with Cheque flow submit button",
      (WidgetTester tester) async {
    final page = CollectPaymentScreen();
    final bloc = CollectPaymentBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(CollectPaymentDataState(
            paymentEntity: CollectionPaymentEntity(
                recordPtpEntity: RecordPtpEntity()
                  ..selectSubDispositionEntity =
                      SubDispositionDataOfflineModelEntity("Cheque",
                          "actionCode", "contactMode", 0, false, false, false),
                denominationList: [DenominationEntity("500", 20, 10000)],
                contactNumber: "9890473764",
                totalTransactionAmount: 10000.0,
                amountToBeReturned: 0.0,
                totalNoteAndCoins: 20
                // transactionList: [TransactionType("Installment amount", 10000, "insurance")]
                ),
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    await tester.tap(find.byType(FilledButtonWidget).last);
    await tester.pump();
    // assert
    expect(find.textContaining("Submit"), findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with DD flow submit button",
      (WidgetTester tester) async {
    final page = CollectPaymentScreen();
    final bloc = CollectPaymentBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(CollectPaymentDataState(
            paymentEntity: CollectionPaymentEntity(
                recordPtpEntity: RecordPtpEntity()
                  ..selectSubDispositionEntity =
                      SubDispositionDataOfflineModelEntity("DD", "actionCode",
                          "contactMode", 0, false, false, false),
                denominationList: [DenominationEntity("500", 20, 10000)],
                contactNumber: "9890473764",
                totalTransactionAmount: 10000.0,
                amountToBeReturned: 0.0,
                totalNoteAndCoins: 20
                // transactionList: [TransactionType("Installment amount", 10000, "insurance")]
                ),
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    await tester.tap(find.byType(FilledButtonWidget).last);
    await tester.pump();
    // assert
    expect(find.textContaining("Submit"), findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with Dynamic QR flow submit button",
      (WidgetTester tester) async {
    final page = CollectPaymentScreen();
    final bloc = CollectPaymentBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(CollectPaymentDataState(
            paymentEntity: CollectionPaymentEntity(
                recordPtpEntity: RecordPtpEntity()
                  ..selectSubDispositionEntity =
                      SubDispositionDataOfflineModelEntity("Dynamic QR",
                          "actionCode", "contactMode", 0, false, false, false),
                denominationList: [DenominationEntity("500", 20, 10000)],
                contactNumber: "9890473764",
                totalTransactionAmount: 10000.0,
                amountToBeReturned: 0.0,
                totalNoteAndCoins: 20
                // transactionList: [TransactionType("Installment amount", 10000, "insurance")]
                ),
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    await tester.tap(find.byType(FilledButtonWidget).last);
    await tester.pump();
    // assert
    expect(find.textContaining("Submit"), findsOneWidget);
  });
}
