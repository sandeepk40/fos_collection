import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:flutter/cupertino.dart";
import "package:logger/logger.dart";
import "package:uuid/uuid.dart";
import "package:network/assets/constants.dart";

import "../../features/data_sync/outbound/data/models/isolated_network_config_model.dart";
import "../isolated_logger.dart" as logger;

class IsolatedAuthorizationInterceptor extends Interceptor {
  final FirebaseAnalytics? analytics;
  final Uuid uuid;
  final IsolatedNetworkConfigModel configModel;

  IsolatedAuthorizationInterceptor({required this.configModel})
      : uuid = Uuid(),
        analytics = null;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.extra[IS_AUTH_ENABLED] != false) {
      /// Read the access Token
      String? accessToken = configModel.accessToken;
      String? userId = configModel.userId;
      options.extra["USER_ID"] = userId;

      if (accessToken != null) {
        options.headers["Authorization"] = "Bearer $accessToken";
        options.headers["x-correlation-id"] = uuid.v4();
      } else {
        /// access and refresh tokens are expired
        logger.log(
            level: FOSLogLevel.info,
            module: "NETWORK",
            message: "Access and Refresh Token is Null");
        analytics?.logEvent(
            name: "NETWORK_ERROR_ACCESS_TOKEN_NOT_FOUND",
            parameters: {
              "path": options.uri.toString(),
              "headers": options.headers.toString(),
              "error": "Access and Refresh Token is Null",
              "data": options.data.toString(),
              "user_id": userId,
            });
      }
      if (options.method == "POST" &&
          options.data != null &&
          (options.data as Map<dynamic, dynamic>).isNotEmpty) {
        options.headers["Content-Type"] = "application/json";
      }

      // changes for master sync
      if (_isMasterSyncApi(options)) {
        options.headers["Accept"] = "application/stream";
      } else {
        options.headers["Accept"] = "application/json";
      }
      logger.log(
          level: FOSLogLevel.info,
          module: "NETWORK",
          message: "============== API CALL REQUEST ==============");
      logger.log(
          level: FOSLogLevel.info,
          module: "NETWORK",
          message: options.baseUrl + options.path);
      logger.log(
          level: FOSLogLevel.debug,
          module: "NETWORK",
          message: "Headers: ${options.headers.toString()}");
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "============== API CALL RESPONSE ==============");
    logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: response.realUri.toString());
    logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "Response Status code: ${response.statusCode}");
    super.onResponse(response, handler);
  }

  @visibleForTesting
  IsolatedAuthorizationInterceptor.fromTest(
      this.configModel, this.uuid, this.analytics);

  bool _isMasterSyncApi(RequestOptions options) {
    return options.path.contains("master-sync/download-static-data");
  }
}
