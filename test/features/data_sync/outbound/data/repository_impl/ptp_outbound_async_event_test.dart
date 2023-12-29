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

  RecordPtpEntity createSampleRecordPtpEntity({
    required String modeOfContact,
    required String disposition,
    required String dispositionCode,
    required String subDisposition,
    required String subDispositionCode,
  }) {
    RecordPtpEntity recordPtpEntity = RecordPtpEntity();
    recordPtpEntity.allocatedAccountEntity = AllocatedAccountEntity(
        loanAccountNumber: "HPA101",
        customerEmail: "email@email.com",
        clusterId: "cluster_id",
        customerName: "customerName");
    recordPtpEntity.selectModeOfContact = modeOfContact;
    recordPtpEntity.selectPersonContactedEntity =
        ConfigurationsDataCommonEntity("Customer");
    recordPtpEntity.selectDispositionEntity =
        DispositionDataOfflineModelEntity(disposition, dispositionCode, []);
    recordPtpEntity.selectSubDispositionEntity =
        SubDispositionDataOfflineModelEntity(
            subDisposition, subDispositionCode, "", 0, false, false);
    recordPtpEntity.amount = 10;
    recordPtpEntity.date = DateTime(2024, 12, 21);
    recordPtpEntity.time = "11:00 AM";
    recordPtpEntity.contactFullAddress =
        "F 56, Padmavati Shpg Centre, Vadodara, Gujarat";
    recordPtpEntity.comments = "call customer non contactable (door locked)";
    recordPtpEntity.selectedVehicleSeenOption = kYes;
    recordPtpEntity.selectVehicleWithEntity =
        ConfigurationsDataCommonEntity("Customer");
    recordPtpEntity.selectedVehicleImages = [
      XFile("test/resources/test_image.png")
    ];
    recordPtpEntity.selectProofOfVisitEntity =
        ConfigurationsDataCommonEntity(kOther);
    recordPtpEntity.selectedProofOfImages = [
      XFile("test/resources/test_image.png")
    ];
    recordPtpEntity.selectedInsuranceClaimFormOption = kYes;
    recordPtpEntity.selectedInsuranceClaimFormImages = [
      XFile("test/resources/test_image.png")
    ];
    recordPtpEntity.selectedHaveSeenFIROption = kYes;
    recordPtpEntity.selectedFIRImages = [
      XFile("test/resources/test_image.png")
    ];
    recordPtpEntity.selectedDeathCertificateImages = [
      XFile("test/resources/test_image.png")
    ];
    recordPtpEntity.mentionText = "written mentioned text";
    recordPtpEntity.latitude = 123456;
    recordPtpEntity.longitude = 654321;
    return recordPtpEntity;
  }

  Future<void> ptpSuccessCaseExecute(RecordPtpDB recordPtpDB) async {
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

  final idempotentIdResponseFailure = json.decode('''
   {
     "status": "error",
     "errorResponse": {
       "code": "123",
       "messages": ["idempotentId failure"]
     }
   }
   ''');

  final recordPtpResponseFailure = json.decode('''
   {
     "status": "error",
     "data": {
       "message": "record ptp failure"
     },
     "errorResponse": {
       "code": "123",
       "messages": ["record ptp failure"]
     }
   }
   ''');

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
        requestType: "disposition"))
        .thenThrow((_) => Exception());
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
