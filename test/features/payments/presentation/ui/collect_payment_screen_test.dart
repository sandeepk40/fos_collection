import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_entity.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/collect_payment_screen.dart";
import "package:fos_collection/features/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:mocktail/mocktail.dart" as mocktail;
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:mocktail/mocktail.dart";

class CollectPaymentBlocMock extends bloc_test
    .MockBloc<CollectPaymentEvent, CollectPaymentDataState> implements CollectPaymentBloc {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  // IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // NEW

  Widget makeTestableWidget({Widget? child, required CollectPaymentBloc bloc}) {
    return BlocProvider<CollectPaymentBloc>(
      create: (context) => bloc,
      child: MaterialApp(home: child),
    );
  }

  late MockBuildContext mockBuildContext;

  setUp(() {
    mockBuildContext = MockBuildContext();
  });

  testWidgets("renders Collect payment initial State", (WidgetTester tester) async {
    final page = CollectPaymentScreen();
    final bloc = CollectPaymentBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(
          CollectPaymentDataState());
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("payment_hpa")), findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow",
      (WidgetTester tester) async {
    final page = CollectPaymentScreen();
    final bloc = CollectPaymentBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(CollectPaymentDataState(
        paymentEntity: CollectionPaymentEntity(
            recordPtpEntity: RecordPtpEntity()..selectSubDispositionEntity = SubDispositionDataOfflineModelEntity("Cash", "actionCode", "contactMode"),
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
    // assert
    expect(find.byKey(const Key("payment_hpa")), findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow submit button",
          (WidgetTester tester) async {
        final page = CollectPaymentScreen();
        final bloc = CollectPaymentBlocMock();
        try {
          // arrange
          mocktail.when(() => bloc.state).thenReturn(CollectPaymentDataState(
            paymentEntity: CollectionPaymentEntity(
                recordPtpEntity: RecordPtpEntity()..selectSubDispositionEntity = SubDispositionDataOfflineModelEntity("Cash", "actionCode", "contactMode"),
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
      "renders CollectPaymentDataState State with Cheque flow submit button",
          (WidgetTester tester) async {
        final page = CollectPaymentScreen();
        final bloc = CollectPaymentBlocMock();
        try {
          // arrange
          mocktail.when(() => bloc.state).thenReturn(CollectPaymentDataState(
            paymentEntity: CollectionPaymentEntity(
                recordPtpEntity: RecordPtpEntity()..selectSubDispositionEntity = SubDispositionDataOfflineModelEntity("Cheque", "actionCode", "contactMode"),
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
                recordPtpEntity: RecordPtpEntity()..selectSubDispositionEntity = SubDispositionDataOfflineModelEntity("DD", "actionCode", "contactMode"),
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
                recordPtpEntity: RecordPtpEntity()..selectSubDispositionEntity = SubDispositionDataOfflineModelEntity("Dynamic QR", "actionCode", "contactMode"),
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

