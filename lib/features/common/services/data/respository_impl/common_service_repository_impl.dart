import "dart:convert";
import "package:database/collection/upload_debug/tables/upload_debug_db.dart";
import "package:dio/dio.dart";
import "package:network/assets/constants.dart";
import "package:network/repository/models/result.dart";
import "package:realm/realm.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/functions_utils.dart";
import "../../../../../network/network_service.dart";
import "../../domain/repository/common_service_repository.dart";
import "../datasource/common_service_api.dart";
import "../models/send_error_api_details_req.dart";
import "package:database/collection/upload_debug/upload_debug_db_datasource.dart";

enum DBStatus {
  success,
  emptyList,
  partialSuccess,
  failure,
}

class CommonServiceRepositoryImpl implements CommonServiceRepository {
  late CommonServiceApi commonServiceApi;
  late UploadDebugDbDataSource uploadDebugDbDataSource;
  int batchSize = 5;

  CommonServiceRepositoryImpl(
      {CommonServiceApi? commonServiceApi,
      UploadDebugDbDataSource? uploadDebugDbDataSource}) {
    this.commonServiceApi =
        commonServiceApi ?? CommonServiceApi(CollectionNetworkClient().dio);
    this.uploadDebugDbDataSource = uploadDebugDbDataSource ??
        UploadDebugDbDataSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<bool> saveErrorApiDetailsIntoDB({
    Map? requestBody,
    required Response response,
    required String page,
    String? comments,
  }) async {
    try {
      SendErrorApiDetailsReq requestModel = createSendErrorApiDetailsRequest(
          requestBody: requestBody ?? {},
          response: response,
          page: page,
          comments: comments);
      String requestBodyStr = json.encode(requestModel.toJson());
      UploadDebugDB uploadDebugDB = UploadDebugDB(ObjectId(), requestBodyStr);
      final result =
          await uploadDebugDbDataSource.saveDebugUploadRequest(uploadDebugDB);
      return result;
    } catch (e) {
      return false;
    }
  }

  SendErrorApiDetailsReq createSendErrorApiDetailsRequest({
    required Map requestBody,
    required Response response,
    required String page,
    String? comments,
  }) {
    String url = response.requestOptions.uri.toString();
    var headers = response.requestOptions.headers;
    headers.removeWhere(
      (key, value) =>
          key == "Authorization" ||
          key == "x-correlation-id" ||
          key == X_ENCRYPTION_KEY,
    );
    Map responseData = tryFunction(() => response.data as Map) ?? {};

    SendErrorApiDetailsReq requestModel = SendErrorApiDetailsReq(
      requestHeader: headers,
      requestBody: requestBody,
      response: responseData,
      statusCode: "${response.statusCode}",
      page: page,
      url: url,
      comments: comments ?? "",
    );
    return requestModel;
  }

  @override
  Future<DBStatus> sendErrorApiDetailsToServer() async {
    try {
      var fetchApiRequestList =
          uploadDebugDbDataSource.fetchDebugUploadRequest();
      if (fetchApiRequestList.isEmpty) {
        return DBStatus.emptyList;
      } else {
        List<List<UploadDebugDB>> batches = [];

        for (var i = 0; i < fetchApiRequestList.length; i += batchSize) {
          var end = (i + batchSize < fetchApiRequestList.length)
              ? i + batchSize
              : fetchApiRequestList.length;
          batches.add(fetchApiRequestList.sublist(i, end));
        }

        // Perform API calls in parallel for each batch
        bool allSuccess = true;
        for (var batch in batches) {
          var batchResults = await performApiBatchParallel(batch);
          // Check if any batch fails
          if (batchResults.any((result) => result["status"] == false)) {
            allSuccess = false;
          }
        }
        // Check if all batches were successful
        if (allSuccess) {
          return DBStatus.success;
        } else {
          return DBStatus.partialSuccess;
        }
      }
    } catch (e) {
      return DBStatus.failure;
    }
  }

  Future<List<Map<String, dynamic>>> performApiBatchParallel(
      List<UploadDebugDB> batch) async {
    List<Future<Map<String, dynamic>>> apiCallFutures = [];
    // Start API calls for each item in the batch
    for (var item in batch) {
      apiCallFutures.add(performApiCall(item));
    }
    // Wait for all API calls to complete in parallel
    List<Map<String, dynamic>> batchResults = await Future.wait(apiCallFutures);
    return batchResults;
  }

  Future<Map<String, dynamic>> performApiCall(UploadDebugDB item) async {
    Map<String, dynamic> requestBodyMap = json.decode(item.requestBody);
    var responseModel =
        await commonServiceApi.sendErrorApiDetails(requestBody: requestBodyMap);
    switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
      case APIStatus.success:
        await uploadDebugDbDataSource.clearUploadDebugSuccess(item.id);
        return {"id": item.id, "status": true};

      case APIStatus.failure:
        return {"id": item.id, "status": false};
    }
  }
}
