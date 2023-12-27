import "dart:convert";

import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/file_handler.dart";
import "package:fos_collection/features/data_sync/outbound/data/datasource/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/outbound_sync_event_db.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/record_ptp_db.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/outbound_sync_manager_impl.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/ptp_outbound_sync_event.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/outbound_sync_event.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/outbound_sync_manager.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockFileHandler extends Mock implements FileHandler {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

void main() {
  late PtpOutboundSyncEvent ptpOutboundSyncEvent;
  late MockOutboundSyncEventDBSource mockDBSource;
  late MockRecordPtpApi mockRecordPtpApi;
  late MockFileHandler mockFileHandler;
  setUp(() {
    mockRecordPtpApi = MockRecordPtpApi();
    mockDBSource = MockOutboundSyncEventDBSource();
    mockFileHandler = MockFileHandler();
    ptpOutboundSyncEvent = PtpOutboundSyncEventImpl(
        dbSource: mockDBSource,
        recordPtpApi: mockRecordPtpApi,
        fileHandler: mockFileHandler);
  });

  final idempotentIdResponseSuccess = json.decode('''
   {
     "status": "success",
      "data": {
        "idempotenetId": 123,
        "status": "unique id generated"
      }
   }
   ''');

  final recordPtpResponseSuccess = json.decode('''
   {
     "status": "success",
      "data": {
        "message": "ptp recorded successfully"
      }
   }
   ''');

  test("execute method with success for call followup", () async {
    //given
    RecordPtpDB recordPtpDB = RecordPtpDB("1", "HPA101", kCall, kFollowUp,
        "actionCode", "email@email.com", "cluster_id", "customerName",
        comments: "my new comments", contactNumber: "9876543210");

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseSuccess);

    RecordPtpResponseModel recordPtpResponseModel =
        RecordPtpResponseModel.fromJson(recordPtpResponseSuccess);

    when(() => mockDBSource.getPtpRecord(id: recordPtpDB.id))
        .thenAnswer((_) => recordPtpDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdResponseModel));
    when(() => mockRecordPtpApi.recordPtp(
            idempotencyId: idempotentIdResponseModel.data?.idempotenetId ?? 0,
            requestValues: any(
                named: "requestValues",
                that: containsPair(
                    RecordPtpRequestMapper.hpaNo, recordPtpDB.hpaNumber))))
        .thenAnswer((_) => Future.value(recordPtpResponseModel));
    when(() => mockDBSource.updateSyncEvent(
            id: recordPtpDB.id, syncStatus: DatabaseConstants.completed))
        .thenAnswer((_) => Future.value(true));
    //act
    await ptpOutboundSyncEvent.execute(id: recordPtpDB.id);
    //expect
    verify(() => mockDBSource.updateSyncEvent(
        id: recordPtpDB.id, syncStatus: DatabaseConstants.completed));
  });
}
