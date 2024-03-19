import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";
import "package:database/collection/data_sync/tables/record_ptp_db.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/features/common/services/domain/repository/common_service_repository.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/media_upload_outbound_sync_event.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:mocktail/mocktail.dart";

import "../../mock_data/mock_outbound_sync_event.dart";

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockCommonServiceRepository extends Mock
    implements CommonServiceRepository {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

class MockFileHandler extends Mock implements FileHandler {}

void main() {
  late MediaUploadOutboundSyncEventImpl mediaUploadOutboundSyncEvent;
  late MockRecordPtpApi mockRecordPtpApi;
  late MockCommonServiceRepository mockCommonServiceRepository;
  late MockOutboundSyncEventDBSource mockOutboundSyncEventDBSource;
  late MockFileHandler mockFileHandler;
  setUp(() {
    registerFallbackValue(FakeResponse());
    mockRecordPtpApi = MockRecordPtpApi();
    mockCommonServiceRepository = MockCommonServiceRepository();
    mockOutboundSyncEventDBSource = MockOutboundSyncEventDBSource();
    mockFileHandler = MockFileHandler();
    mediaUploadOutboundSyncEvent = MediaUploadOutboundSyncEventImpl(
        recordPtpApi: mockRecordPtpApi,
        commonServiceRepository: mockCommonServiceRepository,
        dbSource: mockOutboundSyncEventDBSource,
        fileHandler: mockFileHandler);
  });

  void successStubbing(UploadMediaModel uploadMediaModel) {
    when(() => mockFileHandler.base64StringFromDocumentDir(
            lastFilePath: uploadMediaModel.filePath ?? ""))
        .thenAnswer((_) => Future.value(uploadMediaModel.content));
    when(() => mockRecordPtpApi.uploadMediaFilesToS3(
            requestValues: uploadMediaModel.toJson()))
        .thenAnswer((_) => Future.value(mediaUploadSuccessResponse));
    when(() => mockOutboundSyncEventDBSource.updateFileDB(
          filePath: uploadMediaModel.filePath ?? "",
          s3Key: mediaUploadSuccessResponse.data.mediaUploadResponseData?.s3Key,
          fileName:
              mediaUploadSuccessResponse.data.mediaUploadResponseData?.name,
        )).thenAnswer((_) => Future.value(true));
  }

  void apiFailureStubbing(UploadMediaModel uploadMediaModel) {
    when(() => mockFileHandler.base64StringFromDocumentDir(
            lastFilePath: uploadMediaModel.filePath ?? ""))
        .thenAnswer((_) => Future.value(uploadMediaModel.content));
    when(() => mockRecordPtpApi.uploadMediaFilesToS3(
            requestValues: uploadMediaModel.toJson()))
        .thenAnswer((_) => Future.value(mediaUploadIdFailureResponse));
  }

  void apiExceptionStubbing(UploadMediaModel uploadMediaModel) {
    when(() => mockFileHandler.base64StringFromDocumentDir(
            lastFilePath: uploadMediaModel.filePath ?? ""))
        .thenAnswer((_) => Future.value(uploadMediaModel.content));
    when(() => mockRecordPtpApi.uploadMediaFilesToS3(
            requestValues: uploadMediaModel.toJson()))
        .thenThrow((_) => Exception());
  }
  //TODO:- Need to Fix
  /*test("execute for ptp upload with success", () async {
    UploadMediaModel uploadMediaModel = UploadMediaModel(
      name: "fileName1.jpeg",
      content: "base64String",
      extension: "jpeg",
      filePath: "file/fileName1.jpeg",
    );

    RecordPtpDB recordPtpDB = RecordPtpDB("id", vehicleImages: [
      RecordPtpFileDB(uploadMediaModel.filePath ?? ""),
    ]);

    when(() => mockOutboundSyncEventDBSource.getPtpRecord(id: recordPtpDB.id))
        .thenAnswer((_) => recordPtpDB);
    successStubbing(uploadMediaModel);
    var result = await mediaUploadOutboundSyncEvent.execute(
        id: recordPtpDB.id, recordType: OutboundSyncEventDBConstants.ptp);
    expect(result, true);
  });

  test("execute for ptp upload with failure", () async {
    UploadMediaModel uploadMediaModel = UploadMediaModel(
      name: "fileName1.jpeg",
      content: "base64String",
      extension: "jpeg",
      filePath: "file/fileName1.jpeg",
    );

    UploadMediaModel uploadMediaModel2 = UploadMediaModel(
      name: "fileName2.jpeg",
      content: "base64String",
      extension: "jpeg",
      filePath: "file/fileName2.jpeg",
    );

    UploadMediaModel uploadMediaModel3 = UploadMediaModel(
      name: "fileName3.jpeg",
      content: "base64String",
      extension: "jpeg",
      filePath: "file/fileName3.jpeg",
    );

    RecordPtpDB recordPtpDB = RecordPtpDB("id", vehicleImages: [
      RecordPtpFileDB(uploadMediaModel.filePath ?? ""),
      RecordPtpFileDB(uploadMediaModel2.filePath ?? ""),
      RecordPtpFileDB(uploadMediaModel3.filePath ?? ""),
    ]);

    when(() => mockOutboundSyncEventDBSource.getPtpRecord(id: recordPtpDB.id))
        .thenAnswer((_) => recordPtpDB);
    successStubbing(uploadMediaModel);
    apiFailureStubbing(uploadMediaModel2);
    when(() => mockCommonServiceRepository.saveErrorApiDetailsIntoDB(
          requestBody: uploadMediaModel2.toJson(),
          response: any(named: "response"),
          page: ApiPageConstants.recordPtpPage,
        )).thenAnswer((_) => Future.value(true));
    apiExceptionStubbing(uploadMediaModel3);

    var result = await mediaUploadOutboundSyncEvent.execute(
        id: recordPtpDB.id, recordType: OutboundSyncEventDBConstants.ptp);
    expect(result, false);
  });

  test("execute for payment upload with success", () async {
    UploadMediaModel uploadMediaModel = UploadMediaModel(
      name: "fileName1.jpeg",
      content: "base64String",
      extension: "jpeg",
      filePath: "file/fileName1.jpeg",
    );

    CollectPaymentDB recordPtpDB = CollectPaymentDB("id",
        recordPtpDB: RecordPtpDB("id", vehicleImages: [
          RecordPtpFileDB(uploadMediaModel.filePath ?? ""),
        ]));

    when(() =>
            mockOutboundSyncEventDBSource.getCollectPayment(id: recordPtpDB.id))
        .thenAnswer((_) => recordPtpDB);
    successStubbing(uploadMediaModel);
    var result = await mediaUploadOutboundSyncEvent.execute(
        id: recordPtpDB.id, recordType: OutboundSyncEventDBConstants.payment);
    expect(result, true);
  });*/
}
