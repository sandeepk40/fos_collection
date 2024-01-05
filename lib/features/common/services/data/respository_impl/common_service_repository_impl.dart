import "package:dio/dio.dart";
import "package:network/assets/constants.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../network/network_service.dart";
import "../datasource/common_service_api.dart";
import "../models/send_error_api_details_req.dart";

abstract class CommonServiceRepository {
  Future<bool> sendErrorApiDetails({
    required Response response,
    required String page,
    String? comments,
  });
}

class CommonServiceRepositoryImpl implements CommonServiceRepository {
  late CommonServiceApi commonServiceApi;

  CommonServiceRepositoryImpl({CommonServiceApi? commonServiceApi}) {
    this.commonServiceApi =
        commonServiceApi ?? CommonServiceApi(CollectionNetworkClient().dio);
  }

  @override
  Future<bool> sendErrorApiDetails({
    required Response response,
    required String page,
    String? comments,
  }) async {
    try {
      SendErrorApiDetailsReq requestModel = createSendErrorApiDetailsRequest(
          response: response, page: page, comments: comments);

      var responseModel = await commonServiceApi.sendErrorApiDetails(
          requestBody: requestModel.toJson());
      switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return true;
        case APIStatus.failure:
          return false;
      }
    } catch (e) {
      return false;
    }
  }

  SendErrorApiDetailsReq createSendErrorApiDetailsRequest({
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
    Map requestBody = response.requestOptions.data ?? {};

    Map responseData = response.data ?? {};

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
}
