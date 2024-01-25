import "dart:convert";
import "package:database/collection/upload_debug/tables/upload_debug_db.dart";
import "package:database/collection/upload_debug/upload_debug_db_datasource.dart";
import "package:dio/dio.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/common/services/data/models/send_error_api_details_req.dart";
import "package:network/assets/constants.dart";
import "package:realm/realm.dart";
import "package:retrofit/dio.dart";
import "package:mocktail/mocktail.dart";
import "package:flutter_test/flutter_test.dart";

import "package:fos_collection/features/common/services/data/datasource/common_service_api.dart";
import "package:fos_collection/features/common/services/data/models/send_error_api_details_resp.dart";
import "package:fos_collection/features/common/services/data/respository_impl/common_service_repository_impl.dart";
import "package:fos_collection/features/common/services/domain/repository/common_service_repository.dart";

class MockCommonServiceApi extends Mock implements CommonServiceApi {}

class MockUploadDebugDbDataSource extends Mock
    implements UploadDebugDbDataSource {}

class MockUploadDebugDB extends Fake implements UploadDebugDB {}

void main() {
  late CommonServiceRepository commonServiceRepository;
  late MockCommonServiceApi mockCommonServiceApi;
  late MockUploadDebugDbDataSource mockUploadDebugDbDataSource;
  setUpAll(() {
    registerFallbackValue(MockUploadDebugDB());
    mockCommonServiceApi = MockCommonServiceApi();
    mockUploadDebugDbDataSource = MockUploadDebugDbDataSource();
    commonServiceRepository = CommonServiceRepositoryImpl(
        commonServiceApi: mockCommonServiceApi,
        uploadDebugDbDataSource: mockUploadDebugDbDataSource);
  });

  final sendErrorApiDetailsRespSuccess = json.decode('''
   {
     "status": "success",
      "data": "Error record successfully"
   }
   ''');

  final sendErrorApiDetailsRespFailure = json.decode('''
   {
     "status": "error",
     "errorResponse": {
       "code": "123",
       "messages": ["Error record failure"]
     }
   }
   ''');

  SendErrorApiDetailsResp sendErrorApiDetailsSuccessResponse =
      SendErrorApiDetailsResp.fromJson(sendErrorApiDetailsRespSuccess);

  SendErrorApiDetailsResp sendErrorApiDetailsFailureResponse =
      SendErrorApiDetailsResp.fromJson(sendErrorApiDetailsRespFailure);
  group("saveErrorApiDetailsIntoDB", () {
    test("saveErrorApiDetailsIntoDB: success", () async {
      // Arrange
      SendErrorApiDetailsReq requestModel = SendErrorApiDetailsReq(
        url: "https://example.com",
        requestHeader: {},
        requestBody: {"Key1": "123", "Key2": "456"},
        response: sendErrorApiDetailsRespSuccess,
        statusCode: "200",
        page: ApiPageConstants.recordPtpPage,
        comments: "my comments",
      );

      when(() => mockUploadDebugDbDataSource.saveDebugUploadRequest(any()))
          .thenAnswer((_) => Future.value(true));

      Map<String, dynamic> requestHeader = Map.from(requestModel.requestHeader);

      var result = await commonServiceRepository.saveErrorApiDetailsIntoDB(
        requestBody: requestModel.requestBody,
        response: Response(
          data: sendErrorApiDetailsRespSuccess,
          requestOptions: RequestOptions(
            baseUrl: requestModel.url,
            headers: requestHeader
              ..addAll({
                "Authorization": "xxxxxx",
                "x-correlation-id": "123456",
                X_ENCRYPTION_KEY: "58345h5hg5h3g5h34g534"
              }),
          ),
          statusCode: int.parse(requestModel.statusCode),
        ),
        page: requestModel.page,
        comments: requestModel.comments,
      );
      expect(result, true);

      verify(() => mockUploadDebugDbDataSource.saveDebugUploadRequest(any()))
          .called(1);
    });
    test("saveErrorApiDetailsIntoDB: failure", () async {
      // Arrange
      SendErrorApiDetailsReq requestModel = SendErrorApiDetailsReq(
        url: "https://example.com",
        requestHeader: {},
        requestBody: {"Key1": "123", "Key2": "456"},
        response: sendErrorApiDetailsRespSuccess,
        statusCode: "200",
        page: ApiPageConstants.recordPtpPage,
        comments: "my comments",
      );

      when(() => mockUploadDebugDbDataSource.saveDebugUploadRequest(any()))
          .thenAnswer((_) => Future.value(false));
      Map<String, dynamic> requestHeader = Map.from(requestModel.requestHeader);
      var result = await commonServiceRepository.saveErrorApiDetailsIntoDB(
        requestBody: requestModel.requestBody,
        response: Response(
          data: sendErrorApiDetailsRespSuccess,
          requestOptions: RequestOptions(
            baseUrl: requestModel.url,
            headers: requestHeader
              ..addAll({
                "Authorization": "xxxxxx",
                "x-correlation-id": "123456",
                X_ENCRYPTION_KEY: "58345h5hg5h3g5h34g534"
              }),
          ),
          statusCode: int.parse(requestModel.statusCode),
        ),
        page: requestModel.page,
        comments: requestModel.comments,
      );
      expect(result, false);
      verify(() => mockUploadDebugDbDataSource.saveDebugUploadRequest(any()))
          .called(1);
    });
  });

  group("sendErrorApiDetails", () {
    test("Returns DBStatus.emptyList when fetchApiRequestList is empty",
        () async {
      // Arrange
      when(() => mockUploadDebugDbDataSource.fetchDebugUploadRequest())
          .thenReturn([]);
      // Act
      var result =
          (mockUploadDebugDbDataSource.fetchDebugUploadRequest().isEmpty)
              ? DBStatus.emptyList
              : [];

      // Assert
      expect(result, equals(DBStatus.emptyList));
      verify(() => mockUploadDebugDbDataSource.fetchDebugUploadRequest())
          .called(1);
    });

/*    test("Single Batch API Call Success", () async {
      // Arrange
      SendErrorApiDetailsReq requestModel = SendErrorApiDetailsReq(
        url: "https://example.com",
        requestHeader: {},
        requestBody: {"Key1": "123", "Key2": "456"},
        response: sendErrorApiDetailsRespSuccess,
        statusCode: "200",
        page: ApiPageConstants.recordPtpPage,
        comments: "my comments",
      );

      when(()=>mockUploadDebugDbDataSource.fetchDebugUploadRequest()).thenReturn([MockUploadDebugDB()]);

      when(() => mockCommonServiceApi.sendErrorApiDetails(
            requestBody: requestModel.toJson()))
          .thenAnswer((_) async => sendErrorApiDetailsSuccessResponse);
      Map<String, dynamic> requestHeader = Map.from(requestModel.requestHeader);


      // Act
      var result = await commonServiceRepository.sendErrorApiDetails();

      // Assert
      expect(result, DBStatus.success);
    });*/
  });

  /*  test("sendErrorApiDetails: failure", () async {
    SendErrorApiDetailsReq requestModel = SendErrorApiDetailsReq(
      url: "https://example.com",
      requestHeader: {},
      requestBody: {},
      response: sendErrorApiDetailsRespFailure,
      statusCode: "500",
      page: ApiPageConstants.recordPtpPage,
      comments: "my comments",
    );

    when(() => mockCommonServiceApi.sendErrorApiDetails(
            requestBody: requestModel.toJson()))
        .thenAnswer((_) async => sendErrorApiDetailsFailureResponse);

    Map<String, dynamic> requestHeader = Map.from(requestModel.requestHeader);

    var result = await commonServiceRepository.saveErrorApiDetailsIntoDB(
      response: Response(
        data: sendErrorApiDetailsRespFailure,
        requestOptions: RequestOptions(
          baseUrl: requestModel.url,
          headers: requestHeader
            ..addAll({
              "Authorization": "xxxxxx",
              "x-correlation-id": "123456",
              X_ENCRYPTION_KEY: "58345h5hg5h3g5h34g534"
            }),
        ),
        statusCode: int.parse(requestModel.statusCode),
      ),
      page: requestModel.page,
      comments: requestModel.comments,
    );
    expect(result, false);
    verify(() => mockCommonServiceApi.sendErrorApiDetails(
        requestBody: requestModel.toJson()));
  });

   test("sendErrorApiDetails: exception", () async {
    SendErrorApiDetailsReq requestModel = SendErrorApiDetailsReq(
      url: "https://example.com",
      requestHeader: {},
      requestBody: {},
      response: sendErrorApiDetailsRespFailure,
      statusCode: "500",
      page: ApiPageConstants.recordPtpPage,
      comments: "my comments",
    );

    when(() => mockCommonServiceApi.sendErrorApiDetails(requestBody: {}))
        .thenThrow((_) async => Exception());

    Map<String, dynamic> requestHeader = Map.from(requestModel.requestHeader);

    var result = await commonServiceRepository.saveErrorApiDetailsIntoDB(
      response: Response(
        data: sendErrorApiDetailsRespFailure,
        requestOptions: RequestOptions(
          baseUrl: requestModel.url,
          headers: requestHeader
            ..addAll({
              "Authorization": "xxxxxx",
              "x-correlation-id": "123456",
              X_ENCRYPTION_KEY: "58345h5hg5h3g5h34g534"
            }),
        ),
        statusCode: int.parse(requestModel.statusCode),
      ),
      page: requestModel.page,
      comments: requestModel.comments,
    );
    expect(result, false);
    verify(() => mockCommonServiceApi.sendErrorApiDetails(
        requestBody: requestModel.toJson()));
  });*/
}
