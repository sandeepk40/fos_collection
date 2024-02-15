// import "package:config/config.dart";
import "package:dio/dio.dart";
// import "package:firebase_analytics/firebase_analytics.dart";
// import "package:network/authorization/authorization_interceptor.dart";
// import "package:network/encryption/encryption_interceptor.dart";
// import "package:network/error_handler/error_interceptor.dart";
// import "package:network/networkmanager/firebase_performance_interceptor.dart";
// import "package:network_logger/network_logger.dart";

import "../features/data_sync/outbound/data/models/isolated_network_config_model.dart";
import "interceptors/isolated_authorization_interceptor.dart";
import "interceptors/isolated_encryption_interceptor.dart";
import "interceptors/isolated_error_interceptor.dart";

/// this is used for sapId comparison during SSO login
// String USER_ID = "";

class IsolatedNetworkClient {
  static late Dio _dio;

  IsolatedNetworkClient(IsolatedNetworkConfigModel configModel) {
    final String baseUrl = configModel.collectionBaseUrl;
    final String rsaKey = configModel.rsaKey;
    final bool isEncryptionEnabled = configModel.isEncryptionEnabled;

    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(milliseconds: configModel.connectTimeOut),
        receiveTimeout: Duration(milliseconds: configModel.receiveTimeOut),
      ),
    );

    _dio.interceptors
        .add(IsolatedAuthorizationInterceptor(configModel: configModel));
    _dio.interceptors.add(IsolatedEncryptionInterceptor(
        isEncryptionEnabled: isEncryptionEnabled,
        rsaKey: rsaKey,
        analytics: null));
    _dio.interceptors.add(
        IsolatedErrorInterceptor(analytics: null, configModel: configModel));
    // _dio.interceptors.add(FirebasePerformanceInterceptor());
    // _dio.interceptors.add(DioNetworkLogger());
  }

  Dio get dio => _dio;

  void dispose() {
    _dio.close();
  }
}
