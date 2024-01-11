import "dart:io";
import "package:mocktail/mocktail.dart";
import "package:flutter_test/flutter_test.dart";

import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/collect_payment_db.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_req_model.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_res_model.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/payment_outbound_sync_event.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/outbound_sync_event.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";

import "../../mock_data/mock_outbound_sync_event.dart";

void main() {
  late PaymentOutboundSyncEvent paymentOutboundSyncEvent;
  late MockOutboundSyncEventDBSource mockDBSource;
  late MockRecordPtpApi mockRecordPtpApi;
  late MockCollectPaymentApi mockCollectPaymentApi;
  late MockCommonServiceRepository mockCommonServiceRepository;

  late FileHandler fileHandler;
  late MockFileSystem mockFileSystem;
  setUp(() {
    registerFallbackValue(FakeResponse());

    mockRecordPtpApi = MockRecordPtpApi();
    mockCollectPaymentApi = MockCollectPaymentApi();
    mockDBSource = MockOutboundSyncEventDBSource();
    mockFileSystem = MockFileSystem();
    fileHandler = FileHandler(fileSystem: mockFileSystem);
    mockCommonServiceRepository = MockCommonServiceRepository();
    paymentOutboundSyncEvent = PaymentOutboundSyncEventImpl(
      recordPtpApi: mockRecordPtpApi,
      paymentApi: mockCollectPaymentApi,
      dbSource: mockDBSource,
      fileHandler: fileHandler,
      commonServiceRepository: mockCommonServiceRepository,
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
    expect(idempotentIdSuccessResponse.data.toJson().isNotEmpty, true);
    expect(collectPaymentSuccessResponse.data.toJson().isNotEmpty, true);

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdSuccessResponse));
    when(() => mockCollectPaymentApi.submitPayment(
            idempotencyId:
                idempotentIdSuccessResponse.data.data?.idempotenetId ?? 0,
            requestValues: any(
                named: "requestValues",
                that: containsPair(RecordPtpRequestMapper.hpaNo,
                    collectPaymentDB.recordPtpDB!.hpaNumber))))
        .thenAnswer((_) => Future.value(collectPaymentSuccessResponse));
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

    expect(idempotentIdFailureResponse.data.toJson().isNotEmpty, true);

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdFailureResponse));
    when(() => mockCommonServiceRepository.sendErrorApiDetails(
          requestBody: any(named: "requestBody"),
          response: any(named: "response"),
          page: ApiPageConstants.collectPaymentPage,
        )).thenAnswer((_) async => true);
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

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdSuccessResponse));
    when(() => mockCollectPaymentApi.submitPayment(
            idempotencyId:
                idempotentIdSuccessResponse.data.data?.idempotenetId ?? 0,
            requestValues: any(
                named: "requestValues",
                that: containsPair(RecordPtpRequestMapper.hpaNo,
                    collectPaymentDB.recordPtpDB!.hpaNumber))))
        .thenAnswer((_) => Future.value(collectPaymentFailureResponse));
    when(() => mockCommonServiceRepository.sendErrorApiDetails(
          requestBody: any(named: "requestBody"),
          response: any(named: "response"),
          page: ApiPageConstants.collectPaymentPage,
        )).thenAnswer((_) async => true);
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

    when(() => mockDBSource.getCollectPayment(id: collectPaymentDB.id))
        .thenAnswer((_) => collectPaymentDB);
    when(() => mockRecordPtpApi.createRecordPtpUniqueIdempotentId(
            requestType: "disposition"))
        .thenAnswer((_) => Future.value(idempotentIdSuccessResponse));
    when(() => mockCollectPaymentApi.submitPayment(
            idempotencyId:
                idempotentIdSuccessResponse.data.data?.idempotenetId ?? 0,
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
