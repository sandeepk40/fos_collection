import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/outbound_sync_event_db.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/outbound_sync_manager_impl.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/outbound_sync_event.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/outbound_sync_manager.dart";
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";

class MockPtpOutboundSyncEvent extends Mock implements PtpOutboundSyncEvent {}

class MockPaymentOutboundSyncEvent extends Mock
    implements PaymentOutboundSyncEvent {}

class MockMediaUploadOutboundSyncEvent extends Mock
    implements MediaUploadOutboundSyncEvent {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

class MockPostEventOutboundSyncEvent extends Mock
    implements PostEventOutboundSyncEvent {}

class MockNonCustomerVisitOutboundSyncEvent extends Mock
    implements NonCustomerVisitOutboundSyncEvent {}

void main() {
  late OutboundSyncManager manager;
  late MockPtpOutboundSyncEvent mockPtpSyncEvent;
  late MockPaymentOutboundSyncEvent mockPaymentSyncEvent;
  late MockOutboundSyncEventDBSource mockDBSource;
  late MockMediaUploadOutboundSyncEvent mockMediaUploadOutboundSyncEvent;
  late MockPostEventOutboundSyncEvent mockPostEventOutboundSyncEvent;
  late MockNonCustomerVisitOutboundSyncEvent mockNonCustomerVisitSyncEvent;

  setUp(() {
    mockPtpSyncEvent = MockPtpOutboundSyncEvent();
    mockPaymentSyncEvent = MockPaymentOutboundSyncEvent();
    mockDBSource = MockOutboundSyncEventDBSource();
    mockMediaUploadOutboundSyncEvent = MockMediaUploadOutboundSyncEvent();
    mockPostEventOutboundSyncEvent = MockPostEventOutboundSyncEvent();
    mockNonCustomerVisitSyncEvent = MockNonCustomerVisitOutboundSyncEvent();

    manager = OutboundSyncManagerImpl(
      ptpOutboundSyncEvent: mockPtpSyncEvent,
      paymentOutboundSyncEvent: mockPaymentSyncEvent,
      dbSource: mockDBSource,
      mediaUploadOutboundSyncEvent: mockMediaUploadOutboundSyncEvent,
      postEventOutboundSyncEvent: mockPostEventOutboundSyncEvent,
      nonCustomerVisitOutboundSyncEvent: mockNonCustomerVisitSyncEvent,
    );
  });

  test("n numbers operation execute parallel, outbound sync is finished",
      () async {
    //given
    List<OutboundSyncEventDB> events = [
      OutboundSyncEventDB("1", OutboundSyncEventDBConstants.ptp,
          OutboundSyncEventDBConstants.created),
      OutboundSyncEventDB("2", OutboundSyncEventDBConstants.ptp,
          OutboundSyncEventDBConstants.created),
      OutboundSyncEventDB("3", OutboundSyncEventDBConstants.ptp,
          OutboundSyncEventDBConstants.created),
      OutboundSyncEventDB("4", OutboundSyncEventDBConstants.payment,
          OutboundSyncEventDBConstants.created),
      OutboundSyncEventDB("5", OutboundSyncEventDBConstants.payment,
          OutboundSyncEventDBConstants.created),
      OutboundSyncEventDB("6", OutboundSyncEventDBConstants.payment,
          OutboundSyncEventDBConstants.created),
      OutboundSyncEventDB("7", OutboundSyncEventDBConstants.postEvent,
          OutboundSyncEventDBConstants.created),
    ];

    when(() => mockDBSource.getPendingSyncEvents()).thenAnswer((_) => events);

    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "1", recordType: OutboundSyncEventDBConstants.ptp))
        .thenAnswer((_) => Future.value(true));
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "2", recordType: OutboundSyncEventDBConstants.ptp))
        .thenAnswer((_) => Future.value(true));
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "3", recordType: OutboundSyncEventDBConstants.ptp))
        .thenAnswer((_) => Future.value(true));
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "4", recordType: OutboundSyncEventDBConstants.payment))
        .thenAnswer((_) => Future.value(true));
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "5", recordType: OutboundSyncEventDBConstants.payment))
        .thenAnswer((_) => Future.value(true));
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "6", recordType: OutboundSyncEventDBConstants.payment))
        .thenAnswer((_) => Future.value(true));
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "7", recordType: OutboundSyncEventDBConstants.postEvent))
        .thenAnswer((_) => Future.value(true));

    when(() => mockPtpSyncEvent.execute(id: "1"))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPtpSyncEvent.execute(id: "2"))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPtpSyncEvent.execute(id: "3"))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPaymentSyncEvent.execute(id: "4"))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPaymentSyncEvent.execute(id: "5"))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPaymentSyncEvent.execute(id: "6"))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPostEventOutboundSyncEvent.execute(id: "7"))
        .thenAnswer((_) => Future.value(true));
    when(() => mockDBSource.deleteAllOutboundSyncEvent())
        .thenAnswer((_) => Future.value(true));
    //act
    bool isCompleted = await manager.execute(sendInfo: (status) {
      expect(
          (status == OutboundSyncStatus.started ||
              status == OutboundSyncStatus.finished),
          true);
    });
    //expect
    verify(() => mockMediaUploadOutboundSyncEvent.execute(
        id: "1", recordType: OutboundSyncEventDBConstants.ptp));
    verify(() => mockMediaUploadOutboundSyncEvent.execute(
        id: "2", recordType: OutboundSyncEventDBConstants.ptp));
    verify(() => mockMediaUploadOutboundSyncEvent.execute(
        id: "3", recordType: OutboundSyncEventDBConstants.ptp));
    verify(() => mockMediaUploadOutboundSyncEvent.execute(
        id: "4", recordType: OutboundSyncEventDBConstants.payment));
    verify(() => mockMediaUploadOutboundSyncEvent.execute(
        id: "5", recordType: OutboundSyncEventDBConstants.payment));
    verify(() => mockMediaUploadOutboundSyncEvent.execute(
        id: "6", recordType: OutboundSyncEventDBConstants.payment));

    verify(() => mockPtpSyncEvent.execute(id: "1"));
    verify(() => mockPtpSyncEvent.execute(id: "2"));
    verify(() => mockPtpSyncEvent.execute(id: "3"));
    verify(() => mockPaymentSyncEvent.execute(id: "4"));
    verify(() => mockPaymentSyncEvent.execute(id: "5"));
    verify(() => mockPaymentSyncEvent.execute(id: "6"));
    expect(isCompleted, true);
  });

  test("n numbers operation execute parallel, outbound sync is alreadySynced",
      () async {
    when(() => mockDBSource.getPendingSyncEvents()).thenAnswer((_) => []);
    //act
    bool isCompleted = await manager.execute(sendInfo: (status) {
      expect((status == OutboundSyncStatus.alreadySynced), true);
    });
    expect(isCompleted, true);
  });

  test(
      "n numbers operation execute parallel, outbound sync is failed due to media upload",
      () async {
    //given
    List<OutboundSyncEventDB> events = [
      OutboundSyncEventDB("1", OutboundSyncEventDBConstants.ptp,
          OutboundSyncEventDBConstants.created),
      OutboundSyncEventDB("2", OutboundSyncEventDBConstants.payment,
          OutboundSyncEventDBConstants.created),
    ];
    when(() => mockDBSource.getPendingSyncEvents()).thenAnswer((_) => events);
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "1", recordType: OutboundSyncEventDBConstants.ptp))
        .thenAnswer((_) => Future.value(true));
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "2", recordType: OutboundSyncEventDBConstants.payment))
        .thenAnswer((_) => Future.value(false));
    //act
    bool isCompleted = await manager.execute(sendInfo: (status) {
      expect(
          (status == OutboundSyncStatus.started ||
              status == OutboundSyncStatus.failed),
          true);
    });
    expect(isCompleted, false);
  });

  //TODO:- Need to fix it
  /*test(
      "n numbers operation execute parallel, outbound sync is failed due to payment",
      () async {
    //given
    List<OutboundSyncEventDB> events = [
      OutboundSyncEventDB("1", OutboundSyncEventDBConstants.ptp,
          OutboundSyncEventDBConstants.created),
      OutboundSyncEventDB("2", OutboundSyncEventDBConstants.payment,
          OutboundSyncEventDBConstants.created),
    ];
    when(() => mockDBSource.getPendingSyncEvents()).thenAnswer((_) => events);
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "1", recordType: OutboundSyncEventDBConstants.ptp))
        .thenAnswer((_) => Future.value(true));
    when(() => mockMediaUploadOutboundSyncEvent.execute(
            id: "2", recordType: OutboundSyncEventDBConstants.payment))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPtpSyncEvent.execute(id: "1"))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPaymentSyncEvent.execute(id: "2"))
        .thenAnswer((_) => Future.value(false));
    //act
    bool isCompleted = await manager.execute(sendInfo: (status) {
      expect(
          (status == OutboundSyncStatus.started ||
              status == OutboundSyncStatus.failed),
          true);
    });
    expect(isCompleted, false);
  });*/
}
