import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:logger/logger.dart";
import "package:network/assets/constants.dart";
import "package:network/error_handler/interceptor_error_response.dart";

import "isolated_payload_decrypter.dart";
import "../../features/data_sync/outbound/data/models/isolated_network_config_model.dart";
import "../isolated_logger.dart" as Logger;

class IsolatedErrorInterceptor extends Interceptor {
  final FirebaseAnalytics? analytics;
  final IsolatedNetworkConfigModel configModel;

  static int? getStatusCode;

  IsolatedErrorInterceptor(
      {required this.analytics, required this.configModel});

  IsolatedErrorInterceptor.fromTest(
      {required this.configModel, required this.analytics});

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    var errorResponse = {};
    var aesKey = err.requestOptions.extra[AES_KEY];

    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message: "============== API CALL ERROR ==============");
    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message: "Access token: ${configModel.accessToken}");
    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message: "Access token expiry time: ${configModel.accessTokenExpiry}");

    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message:
            "${err.requestOptions.uri.toString()},Error Type: ${err.type.toString()} Status Code: ${err.response?.statusCode}");
    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message:
            "${err.requestOptions.uri.toString()}, Response Code: ${err.response?.data.toString()}");

    if (err.response?.statusCode == 401) {
      Logger.log(
          level: FOSLogLevel.info,
          module: "Error Intercept",
          message: "Access Token is invalid");

      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
      return;
    }

    if (aesKey != null) {
      try {
        errorResponse = IsolatedPayloadDecrypter(aesKey: aesKey).decryptPayload(
                payload: err.response?.data?["responseEncryptedData"] ?? "") ??
            {};
        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "Decrypted error response successful, Response data: ${errorResponse.toString()}");
      } catch (e) {
        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "========= Payload Decryption Failure Started, AES: ${aesKey.toString()} =========");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message: "Catch error: ${e.toString()}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message: "Url: ${err.requestOptions.uri.toString()}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "ENCRYPTED RESPONSE BODY: ${err.response?.data?["responseEncryptedData"]}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "ENCRYPTED REQUEST BODY: ${err.requestOptions.data?["requestEncryptedData"]}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "UNENCRYPTED REQUEST BODY: ${err.requestOptions.extra[unencryptedPayload]}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "========= Payload Decryption Failure Ended, AES: ${aesKey.toString()} =========");

        analytics
            ?.logEvent(name: "NETWORK_ERROR_DECRYPTION_FAILED", parameters: {
          "path": err.requestOptions.uri.toString(),
          "http_status_code": "${err.response?.statusCode}",
          "headers": err.requestOptions.headers.toString(),
          "error": e.toString(),
          "data": "${err.response?.data.toString()}",
          "user_id": err.requestOptions.extra["USER_ID"],
        });
      }
    }
    if (err.type == DioExceptionType.receiveTimeout) {
      getStatusCode = 408;
    } else {
      getStatusCode = err.response?.statusCode;
    }
    var response = err.response;

    if (errorResponse.isNotEmpty) {
      response?.data = errorResponse;
    }
    analytics?.logEvent(name: "NETWORK_API_FAILED", parameters: {
      "path": err.requestOptions.uri.toString(),
      "http_status_code": "${err.response?.statusCode}",
      "headers": err.requestOptions.headers.toString(),
      "error_type": err.type.toString(),
      "user_id": err.requestOptions.extra["USER_ID"],
      "data": "${err.response?.data.toString()}"
    });
    if (response == null || (response.data as Map).isEmpty) {
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
    } else {
      handler.resolve(response);
    }
  }
}
