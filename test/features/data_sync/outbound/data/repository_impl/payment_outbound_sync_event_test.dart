import "dart:io";

import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/collect_payment_db.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_req_model.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_res_model.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_entity.dart";
import "package:mocktail/mocktail.dart";

import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/data_sync/outbound/data/datasource/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/payment_outbound_sync_event.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/outbound_sync_event.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/payment/data/datasource/remote/collect_payment_api.dart";

import "../../mock_data/mock_outbound_sync_event.dart";

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockCollectPaymentApi extends Mock implements CollectPaymentApi {}

class MockFileSystem extends Mock implements FileSystem {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

void main() {
  late PaymentOutboundSyncEvent paymentOutboundSyncEvent;
  late MockOutboundSyncEventDBSource mockDBSource;
  late MockRecordPtpApi mockRecordPtpApi;
  late MockCollectPaymentApi mockCollectPaymentApi;

  late FileHandler fileHandler;
  late MockFileSystem mockFileSystem;
  setUp(() {
    mockRecordPtpApi = MockRecordPtpApi();
    mockCollectPaymentApi = MockCollectPaymentApi();
    mockDBSource = MockOutboundSyncEventDBSource();
    mockFileSystem = MockFileSystem();
    fileHandler = FileHandler(fileSystem: mockFileSystem);
    paymentOutboundSyncEvent = PaymentOutboundSyncEventImpl(
      recordPtpApi: mockRecordPtpApi,
      paymentApi: mockCollectPaymentApi,
      dbSource: mockDBSource,
      fileHandler: fileHandler,
    );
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

  Future<void> paymentSuccessCaseExecute(
      CollectPaymentDB collectPaymentDB) async {
    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseSuccess);
    expect(idempotentIdResponseModel.toJson().isNotEmpty, true);


    CollectPaymentResponseModel collectPaymentResponseModel =
        CollectPaymentResponseModel.fromJson(collectPaymentResponseSuccess);
    expect(collectPaymentResponseModel.toJson().isNotEmpty, true);

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdResponseModel));
    when(() => mockCollectPaymentApi.submitPayment(
            idempotencyId: idempotentIdResponseModel.data?.idempotenetId ?? 0,
            requestValues: any(
                named: "requestValues",
                that: containsPair(RecordPtpRequestMapper.hpaNo,
                    collectPaymentDB.recordPtpDB!.hpaNumber))))
        .thenAnswer((_) => Future.value(collectPaymentResponseModel));
    when(() => mockDBSource.updateSyncEvent(
            id: collectPaymentDB.id, syncStatus: DatabaseConstants.completed))
        .thenAnswer((_) => Future.value(true));
    //act
    await paymentOutboundSyncEvent.execute(id: collectPaymentDB.id);
    //expect
    verify(() => mockDBSource.updateSyncEvent(
        id: collectPaymentDB.id, syncStatus: DatabaseConstants.completed));
  }

  test("execute method with success for call - FollowUp", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCollectPayment,
      dispositionCode: "",
      subDisposition: kCash,
      subDispositionCode: "CP_Cash",
    );
    var collectionPaymentEntity = createSampleCollectPaymentEntity(
      recordPtpEntity: recordPtpEntity,
    );
    stubbingFileHandling();

    CollectPaymentDB collectPaymentDB =
        await CollectPaymentRequestMapper(fileHandler: fileHandler)
            .createCollectPayment(paymentEntity: collectionPaymentEntity);

    await paymentSuccessCaseExecute(collectPaymentDB);
  });

  test("execute method with success for call - FollowUp", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCollectPayment,
      dispositionCode: "",
      subDisposition: kCheque,
      subDispositionCode: "CP_Cheque",
    );
    var collectionPaymentEntity = createSampleCollectPaymentEntity(
      recordPtpEntity: recordPtpEntity,
    );
    stubbingFileHandling();

    CollectPaymentDB collectPaymentDB =
    await CollectPaymentRequestMapper(fileHandler: fileHandler)
        .createCollectPayment(paymentEntity: collectionPaymentEntity);

    await paymentSuccessCaseExecute(collectPaymentDB);
  });

  test("execute method with IdempotentId request failure", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCollectPayment,
      dispositionCode: "",
      subDisposition: kCheque,
      subDispositionCode: "CP_Cheque",
    );
    var collectionPaymentEntity = createSampleCollectPaymentEntity(
      recordPtpEntity: recordPtpEntity,
    );
    stubbingFileHandling();

    CollectPaymentDB collectPaymentDB =
        await CollectPaymentRequestMapper(fileHandler: fileHandler)
            .createCollectPayment(paymentEntity: collectionPaymentEntity);

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseFailure);
    expect(idempotentIdResponseModel.toJson().isNotEmpty, true);

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdResponseModel));
    //act
    bool result =
        await paymentOutboundSyncEvent.execute(id: collectPaymentDB.id);
    //expect
    expect(result, false);
  });

  test("execute method with ptp request failure", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCollectPayment,
      dispositionCode: "",
      subDisposition: kDD,
      subDispositionCode: "CP_DD",
    );
    var collectionPaymentEntity = createSampleCollectPaymentEntity(
      recordPtpEntity: recordPtpEntity,
    );
    stubbingFileHandling();

    CollectPaymentDB collectPaymentDB =
        await CollectPaymentRequestMapper(fileHandler: fileHandler)
            .createCollectPayment(paymentEntity: collectionPaymentEntity);

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseSuccess);

    CollectPaymentResponseModel collectPaymentResponseModel =
    CollectPaymentResponseModel.fromJson(collectPaymentResponseFailure);

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdResponseModel));
    when(() => mockCollectPaymentApi.submitPayment(
            idempotencyId: idempotentIdResponseModel.data?.idempotenetId ?? 0,
            requestValues: any(
                named: "requestValues",
                that: containsPair(RecordPtpRequestMapper.hpaNo,
                    collectPaymentDB.recordPtpDB!.hpaNumber))))
        .thenAnswer((_) => Future.value(collectPaymentResponseModel));
    when(() => mockDBSource.updateSyncEvent(
            id: collectPaymentDB.id,
            syncStatus: DatabaseConstants.failed,
            syncError: any(named: "syncError")))
        .thenAnswer((_) => Future.value(true));
    //act
    bool result =
        await paymentOutboundSyncEvent.execute(id: collectPaymentDB.id);
    //expect
    expect(result, false);
    verify(() => mockDBSource.updateSyncEvent(
        id: collectPaymentDB.id,
        syncStatus: DatabaseConstants.failed,
        syncError: "collect payment failure"));
  });

  test("execute method with IdempotentId request throw exception", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCollectPayment,
      dispositionCode: "",
      subDisposition: kDynamicQR,
      subDispositionCode: "CP_DynamicQR",
    );
    var collectionPaymentEntity = createSampleCollectPaymentEntity(
      recordPtpEntity: recordPtpEntity,
    );
    stubbingFileHandling();

    CollectPaymentDB collectPaymentDB =
        await CollectPaymentRequestMapper(fileHandler: fileHandler)
            .createCollectPayment(paymentEntity: collectionPaymentEntity);

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseFailure);

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
        requestType: "disposition")).thenThrow((_) => Exception());
    //act
    bool result =
        await paymentOutboundSyncEvent.execute(id: collectPaymentDB.id);
    //expect
    expect(result, false);
  });

  test("execute method with ptp request throw exception", () async {
    //given
    var recordPtpEntity = createSampleRecordPtpEntity(
      modeOfContact: kVisit,
      disposition: kCollectPayment,
      dispositionCode: "",
      subDisposition: kCash,
      subDispositionCode: "CP_Cash",
    );
    var collectionPaymentEntity = createSampleCollectPaymentEntity(
      recordPtpEntity: recordPtpEntity,
    );
    stubbingFileHandling();

    CollectPaymentDB collectPaymentDB =
        await CollectPaymentRequestMapper(fileHandler: fileHandler)
            .createCollectPayment(paymentEntity: collectionPaymentEntity);

    RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
        RecordPtpIdempotentIdResponseModel.fromJson(
            idempotentIdResponseSuccess);

    RecordPtpResponseModel recordPtpResponseModel =
        RecordPtpResponseModel.fromJson(collectPaymentResponseFailure);

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdResponseModel));
    when(() => mockCollectPaymentApi.submitPayment(
            idempotencyId: idempotentIdResponseModel.data?.idempotenetId ?? 0,
            requestValues: any(
                named: "requestValues",
                that: containsPair(RecordPtpRequestMapper.hpaNo,
                    collectPaymentDB.recordPtpDB!.hpaNumber))))
        .thenThrow((_) => Exception());
    //act
    bool result =
        await paymentOutboundSyncEvent.execute(id: collectPaymentDB.id);
    //expect
    expect(result, false);
  });
}
