import "dart:convert";

import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/post_api_db.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/record_payment_print_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/record_print_request_model.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/post_event_outbound_sync_event.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/outbound_sync_event.dart";
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";

import "../../mock_data/mock_outbound_sync_event.dart";

class MockRecordPrintApi extends Mock implements RecordPrintApi {}

// class MockFileSystem extends Mock implements FileSystem {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

void main() {
  late PostEventOutboundSyncEvent postEventOutboundSyncEvent;
  late MockOutboundSyncEventDBSource mockDBSource;
  late MockRecordPrintApi mockRecordPrintApi;
  late MockCommonServiceRepository mockCommonServiceRepository;

  late MockFileSystem mockFileSystem;
  setUp(() {
    registerFallbackValue(FakeResponse());

    mockRecordPrintApi = MockRecordPrintApi();
    mockDBSource = MockOutboundSyncEventDBSource();
    mockFileSystem = MockFileSystem();
    mockCommonServiceRepository = MockCommonServiceRepository();
    postEventOutboundSyncEvent = PostEventOutboundSyncEventImpl(
      dbSource: mockDBSource,
      recordPrintApi: mockRecordPrintApi,
      commonServiceRepository: mockCommonServiceRepository,
    );
  });

  Future<void> recordPrintSuccessCaseExecute(PostApiDB postApiDB) async {
    expect(recordPtpSuccessResponse.data.toJson().isNotEmpty, true);
    final RecordPrintRequestModel recordPrintRequestModel =
        RecordPrintRequestModel(
            hpaNo: "12345",
            receiptNo: "1004260261",
            amount: "13433",
            mode: "Cash",
            mobileNumber: "9845634567");
    when(() => mockDBSource.getPendingPostCallEvents(id: "12345"))
        .thenAnswer((_) => postApiDB);
    when(() => mockRecordPrintApi.recordPrint(
            recordPrintRequestModel: recordPrintRequestModel))
        .thenAnswer((_) => Future.value(recordPrintSuccessResponse));
    when(() => mockRecordPrintApi.recordPrint(
            recordPrintRequestModel: recordPrintRequestModel))
        .thenAnswer((_) => Future.value(recordPrintSuccessResponse));
    when(() => mockDBSource.updateSyncEvent(
            id: postApiDB.id ?? "",
            syncStatus: OutboundSyncEventDBConstants.completed))
        .thenAnswer((_) => Future.value(true));
    //act
    await postEventOutboundSyncEvent.execute(id: postApiDB.id ?? "");
    //expect
    verify(() => mockDBSource.updateSyncEvent(
        id: postApiDB.id ?? "",
        syncStatus: OutboundSyncEventDBConstants.completed));
  }

  test("execute method with success for call - FollowUp", () async {
    //given
    final RecordPrintRequestModel recordPrintRequestModel =
        RecordPrintRequestModel(
            hpaNo: "12345",
            receiptNo: "1004260261",
            amount: "13433",
            mode: "Cash",
            mobileNumber: "9845634567");
    PostApiDB postApiDB = PostApiDB(
      "12345",
      apiName: APIName.recordPrint.name,
      apiRequestBody: jsonEncode(recordPrintRequestModel),
    );

    await recordPrintSuccessCaseExecute(postApiDB);
  });

  test("execute method with record  request failure", () async {
    //given
    final RecordPrintRequestModel recordPrintRequestModel =
        RecordPrintRequestModel(
            hpaNo: "12345",
            receiptNo: "1004260261",
            amount: "13433",
            mode: "Cash",
            mobileNumber: "9845634567");

    PostApiDB postApiDB = PostApiDB(
      "12345",
      apiName: APIName.recordPrint.name,
      apiRequestBody: jsonEncode(recordPrintRequestModel),
    );

    when(() => mockDBSource.getPendingPostCallEvents(id: "12345"))
        .thenAnswer((_) => postApiDB);

    when(() => mockRecordPrintApi.recordPrint(
            recordPrintRequestModel: recordPrintRequestModel))
        .thenAnswer((_) => Future.value(recordPrintFailureResponse));

    when(() => mockCommonServiceRepository.saveErrorApiDetailsIntoDB(
          requestBody: any(named: "requestBody"),
          response: any(named: "response"),
          page: ApiPageConstants.accountDetailPage,
        )).thenAnswer((_) async => true);
    //act
    bool result = await postEventOutboundSyncEvent.execute(id: "12345");
    //expect
    expect(result, false);
  });

  test("execute method with ptp request failure", () async {
    final RecordPrintRequestModel recordPrintRequestModel =
        RecordPrintRequestModel(
            hpaNo: "12345",
            receiptNo: "1004260261",
            amount: "13433",
            mode: "Cash",
            mobileNumber: "9845634567");

    PostApiDB postApiDB = PostApiDB(
      "12345",
      apiName: APIName.recordPrint.name,
      apiRequestBody: jsonEncode(recordPrintRequestModel),
    );

    when(() => mockDBSource.getPendingPostCallEvents(id: "12345"))
        .thenAnswer((_) => postApiDB);

    when(() => mockRecordPrintApi.recordPrint(
            recordPrintRequestModel: recordPrintRequestModel))
        .thenAnswer((_) => Future.value(recordPrintFailureResponse));

    when(() => mockCommonServiceRepository.saveErrorApiDetailsIntoDB(
          requestBody: any(named: "requestBody"),
          response: any(named: "response"),
          page: ApiPageConstants.accountDetailPage,
        )).thenAnswer((_) async => true);

    when(() => mockDBSource.updateSyncEvent(
            id: "12345",
            syncStatus: OutboundSyncEventDBConstants.failed,
            syncError: any(named: "syncError")))
        .thenAnswer((_) => Future.value(true));
    //act
    bool result = await postEventOutboundSyncEvent.execute(id: "12345");
    //expect
    expect(result, false);
    verify(() => mockDBSource.updateSyncEvent(
        id: "12345",
        syncStatus: OutboundSyncEventDBConstants.failed,
        syncError: "record update failure"));
  });
}
