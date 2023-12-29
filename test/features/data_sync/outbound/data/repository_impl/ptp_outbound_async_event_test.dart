import "dart:convert";
import "dart:io";

import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/outbound/data/datasource/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/record_ptp_db.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/ptp_outbound_sync_event.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/outbound_sync_event.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:image_picker/image_picker.dart";
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";

import "../../mock_data/mock_outbound_sync_event.dart";

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockFileSystem extends Mock implements FileSystem {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

void main() {
  late PtpOutboundSyncEvent ptpOutboundSyncEvent;
  late MockOutboundSyncEventDBSource mockDBSource;
  late MockRecordPtpApi mockRecordPtpApi;

  late FileHandler fileHandler;
  late MockFileSystem mockFileSystem;
  setUp(() {
    mockRecordPtpApi = MockRecordPtpApi();
    mockDBSource = MockOutboundSyncEventDBSource();
    mockFileSystem = MockFileSystem();
    fileHandler = FileHandler(fileSystem: mockFileSystem);
    ptpOutboundSyncEvent = PtpOutboundSyncEventImpl(
        dbSource: mockDBSource,
        recordPtpApi: mockRecordPtpApi,
        fileHandler: fileHandler);
  });

  Future<void> ptpSuccessCaseExecute(RecordPtpDB recordPtpDB) async {
    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseSuccess);
    expect(idempotentIdResponseModel.toJson().isNotEmpty, true);

    RecordPtpResponseModel recordPtpResponseModel =
        RecordPtpResponseModel.fromJson(recordPtpResponseSuccess);
    expect(recordPtpResponseModel.toJson().isNotEmpty, true);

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
  }

  test("execute method with success for call - FollowUp", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kCall,
      disposition: kFollowUp,
      dispositionCode: "Follow_Up",
      subDisposition: "",
      subDispositionCode: "",
    );
    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    await ptpSuccessCaseExecute(recordPtpDB);
  });

  test("execute method with success for call - PromiseToPay", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kCall,
      disposition: kPromiseToPay,
      dispositionCode: "Promise_To_Pay",
      subDisposition: "",
      subDispositionCode: "",
    );
    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    await ptpSuccessCaseExecute(recordPtpDB);
  });

  void stubbingFileHandling() {
    when(() => mockFileSystem.getDocumentsDirectory())
        .thenAnswer((_) => Future.value(Directory("documents")));
    when(() => mockFileSystem.createDirectoryIfNotExist(any()))
        .thenAnswer((_) => Future.value(Directory("documents")));
    when(() => mockFileSystem.copyFile(any(), any())).thenAnswer((_) =>
        Future.value(
            File("documents/fos_collection/record_ptp/images/test_image.png")));
    when(() =>
            mockFileSystem.base64EncodeFrom(filePath: any(named: "filePath")))
        .thenAnswer((_) => Future.value("base64 string"));
  }

  test(
      "execute method with success for visit - CustomerNonContactble (DoorLocked)",
      () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCustomerNonContactble,
      dispositionCode: "",
      subDisposition: kDoorLocked,
      subDispositionCode: "CNC_Door_Locked",
    );
    stubbingFileHandling();

    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    await ptpSuccessCaseExecute(recordPtpDB);
  });

  test(
      "execute method with success for visit - CanNotPay (InsuranceClaimPending)",
      () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCanNotPay,
      dispositionCode: "",
      subDisposition: kInsuranceClaimPending,
      subDispositionCode: "CNP_Insurance_Claim_Pending",
    );
    stubbingFileHandling();

    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    await ptpSuccessCaseExecute(recordPtpDB);
  });

  test("execute method with success for visit - CanNotPay (CustomerExpired)",
      () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCanNotPay,
      dispositionCode: "",
      subDisposition: kCustomerExpired,
      subDispositionCode: "CNP_Customer_Expired",
    );
    stubbingFileHandling();

    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    await ptpSuccessCaseExecute(recordPtpDB);
  });

  test(
      "execute method with success for visit - WillNotPay (VehicleTheftStolen)",
      () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kWillNotPay,
      dispositionCode: "",
      subDisposition: kVehicleTheftStolen,
      subDispositionCode: "CNP_Vehicle_Theft_Stolen",
    );
    stubbingFileHandling();

    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    await ptpSuccessCaseExecute(recordPtpDB);
  });

  test("execute method with IdempotentId request failure", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kCall,
      disposition: kFollowUp,
      dispositionCode: "",
      subDisposition: "",
      subDispositionCode: "",
    );
    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseFailure);

    when(() => mockDBSource.getPtpRecord(id: recordPtpDB.id))
        .thenAnswer((_) => recordPtpDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdResponseModel));
    //act
    bool result = await ptpOutboundSyncEvent.execute(id: recordPtpDB.id);
    //expect
    expect(result, false);
  });

  test("execute method with ptp request failure", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kCall,
      disposition: kFollowUp,
      dispositionCode: "",
      subDisposition: "",
      subDispositionCode: "",
    );
    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseSuccess);

    RecordPtpResponseModel recordPtpResponseModel =
        RecordPtpResponseModel.fromJson(recordPtpResponseFailure);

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
            id: recordPtpDB.id,
            syncStatus: DatabaseConstants.failed,
            syncError: any(named: "syncError")))
        .thenAnswer((_) => Future.value(true));
    //act
    bool result = await ptpOutboundSyncEvent.execute(id: recordPtpDB.id);
    //expect
    expect(result, false);
    verify(() => mockDBSource.updateSyncEvent(
        id: recordPtpDB.id,
        syncStatus: DatabaseConstants.failed,
        syncError: "record ptp failure"));
  });

  test("execute method with IdempotentId request throw exception", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kCall,
      disposition: kFollowUp,
      dispositionCode: "",
      subDisposition: "",
      subDispositionCode: "",
    );
    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseFailure);

    when(() => mockDBSource.getPtpRecord(id: recordPtpDB.id))
        .thenAnswer((_) => recordPtpDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
        requestType: "disposition")).thenThrow((_) => Exception());
    //act
    bool result = await ptpOutboundSyncEvent.execute(id: recordPtpDB.id);
    //expect
    expect(result, false);
  });

  test("execute method with ptp request throw exception", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kCall,
      disposition: kFollowUp,
      dispositionCode: "",
      subDisposition: "",
      subDispositionCode: "",
    );
    RecordPtpDB recordPtpDB =
        await RecordPtpRequestMapper(fileHandler: fileHandler)
            .createRecordPtp(recordPtpEntity: recordPtpEntity);

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseSuccess);

    RecordPtpResponseModel recordPtpResponseModel =
        RecordPtpResponseModel.fromJson(recordPtpResponseFailure);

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
        .thenThrow((_) => Exception());
    //act
    bool result = await ptpOutboundSyncEvent.execute(id: recordPtpDB.id);
    //expect
    expect(result, false);
  });
}
