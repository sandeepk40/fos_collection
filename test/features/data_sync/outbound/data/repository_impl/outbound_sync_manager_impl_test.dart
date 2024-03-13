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

void main() {
  late OutboundSyncManager manager;
  late MockPtpOutboundSyncEvent mockPtpSyncEvent;
  late MockPaymentOutboundSyncEvent mockPaymentSyncEvent;
  late MockOutboundSyncEventDBSource mockDBSource;
  late MockMediaUploadOutboundSyncEvent mockPaymentOutboundSyncEvent;
  late MockPostEventOutboundSyncEvent mockPostEventOutboundSyncEvent;

  setUp(() {
    mockPtpSyncEvent = MockPtpOutboundSyncEvent();
    mockPaymentSyncEvent = MockPaymentOutboundSyncEvent();
    mockDBSource = MockOutboundSyncEventDBSource();
    mockPaymentOutboundSyncEvent = MockMediaUploadOutboundSyncEvent();
    mockPostEventOutboundSyncEvent = MockPostEventOutboundSyncEvent();
    manager = OutboundSyncManagerImpl(
        ptpOutboundSyncEvent: mockPtpSyncEvent,
        paymentOutboundSyncEvent: mockPaymentSyncEvent,
        dbSource: mockDBSource,
        mediaUploadOutboundSyncEvent: mockPaymentOutboundSyncEvent,
        postEventOutboundSyncEvent: mockPostEventOutboundSyncEvent);
  });

  test("n numbers operation execute parallel", () async {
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

    when(() => mockPaymentOutboundSyncEvent.execute(
            id: "1", recordType: OutboundSyncEventDBConstants.ptp))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPaymentOutboundSyncEvent.execute(
            id: "2", recordType: OutboundSyncEventDBConstants.ptp))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPaymentOutboundSyncEvent.execute(
            id: "3", recordType: OutboundSyncEventDBConstants.ptp))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPaymentOutboundSyncEvent.execute(
            id: "4", recordType: OutboundSyncEventDBConstants.payment))
        .thenAnswer((_) => Future.value(true));
    when(() => mockPaymentOutboundSyncEvent.execute(
            id: "5", recordType: OutboundSyncEventDBConstants.payment))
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

    //act
    bool isCompleted = await manager.execute();
    //expect
    verify(() => mockPaymentOutboundSyncEvent.execute(
        id: "1", recordType: OutboundSyncEventDBConstants.ptp));
    verify(() => mockPaymentOutboundSyncEvent.execute(
        id: "2", recordType: OutboundSyncEventDBConstants.ptp));
    verify(() => mockPaymentOutboundSyncEvent.execute(
        id: "3", recordType: OutboundSyncEventDBConstants.ptp));
    verify(() => mockPaymentOutboundSyncEvent.execute(
        id: "4", recordType: OutboundSyncEventDBConstants.payment));
    verify(() => mockPaymentOutboundSyncEvent.execute(
        id: "5", recordType: OutboundSyncEventDBConstants.payment));
    verify(() => mockPaymentOutboundSyncEvent.execute(
        id: "6", recordType: OutboundSyncEventDBConstants.payment));

    verify(() => mockPtpSyncEvent.execute(id: "1"));
    verify(() => mockPtpSyncEvent.execute(id: "2"));
    verify(() => mockPtpSyncEvent.execute(id: "3"));
    verify(() => mockPaymentSyncEvent.execute(id: "4"));
    verify(() => mockPaymentSyncEvent.execute(id: "5"));
    verify(() => mockPaymentSyncEvent.execute(id: "6"));
    expect(isCompleted, true);
  });
}
