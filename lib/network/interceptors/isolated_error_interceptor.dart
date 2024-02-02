import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
// import "package:logger/logger.dart";

import "package:network/assets/constants.dart";
// import "package:network/authentication/apigee/apigee_auth.dart";
import "package:network/encryption/payload_decrypter.dart";
import "package:network/error_handler/interceptor_error_response.dart";

import '../../features/data_sync/outbound/data/models/isolated_network_config_model.dart';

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
    // Logger.log(
    //     level: FOSLogLevel.error,
    //     module: "NETWORK",
    //     message: "============== API CALL ERROR ==============");
    // Logger.log(
    //     level: FOSLogLevel.error,
    //     module: "NETWORK",
    //     message: "Access token: ${configModel.accessToken}");
    // Logger.log(
    //     level: FOSLogLevel.error,
    //     module: "NETWORK",
    //     message:
    //         "Access token expiry time: ${configModel.accessTokenExpiry}");
    //
    // Logger.log(
    //     level: FOSLogLevel.error,
    //     module: "NETWORK",
    //     message:
    //         "${err.requestOptions.uri.toString()},Error Type: ${err.type.toString()} Status Code: ${err.response?.statusCode}");
    // Logger.log(
    //     level: FOSLogLevel.error,
    //     module: "NETWORK",
    //     message:
    //         "${err.requestOptions.uri.toString()}, Response Code: ${err.response?.data.toString()}");
    if (err.requestOptions.extra[AES_KEY] != null) {
      try {
        errorResponse =
            PayloadDecrypter(aesKey: err.requestOptions.extra[AES_KEY])
                    .decryptPayload(
                        payload: err.response?.data?["responseEncryptedData"] ??
                            "") ??
                {};
        // Logger.log(
        //     level: FOSLogLevel.error,
        //     module: "NETWORK",
        //     message:
        //         "Decrypted error response successful, Response data: ${errorResponse.toString()}");
      } catch (e) {
        // Logger.log(
        //     level: FOSLogLevel.error,
        //     module: "NETWORK",
        //     message: "Decrypted error response failed");
        //
        // Logger.log(
        //     level: FOSLogLevel.error,
        //     module: "NETWORK",
        //     message:
        //         "ENCRYPTED RESPONSE BODY: ${err.response?.data?["responseEncryptedData"]}");
        //
        // Logger.log(
        //     level: FOSLogLevel.error,
        //     module: "NETWORK",
        //     message: "AES KEY: ${err.requestOptions.extra[AES_KEY]}");
        //
        // Logger.log(
        //     level: FOSLogLevel.error,
        //     module: "NETWORK",
        //     message:
        //         "ENCRYPTED REQUEST BODY: ${err.requestOptions.data?["requestEncryptedData"]}");
        //
        // Logger.log(
        //     level: FOSLogLevel.error,
        //     module: "NETWORK",
        //     message:
        //         "UNENCRYPTED REQUEST BODY: ${err.requestOptions.extra[unencryptedPayload]}");

        analytics
            ?.logEvent(name: "NETWORK_ERROR_DECRYPTION_FAILED", parameters: {
          "path": err.requestOptions.uri.toString(),
          "http_status_code": err.response?.statusCode,
          "headers": err.requestOptions.headers.toString(),
          "error": e.toString(),
          "data": err.response?.data.toString(),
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
      "http_status_code": err.response?.statusCode,
      "headers": err.requestOptions.headers.toString(),
      "error_type": err.type.toString(),
      "user_id": err.requestOptions.extra["USER_ID"],
      "data": err.response?.data.toString()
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
