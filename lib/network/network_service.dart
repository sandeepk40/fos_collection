import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:dynatrace_flutter_plugin_dio/dynatrace_flutter_plugin_dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:network/authorization/authorization_interceptor.dart";
import "package:network/encryption/encryption_interceptor.dart";
import "package:network/error_handler/error_interceptor.dart";
import "package:network/networkmanager/firebase_performance_interceptor.dart";
import "package:network/networkmanager/request_queue_interceptor.dart";
import "package:network_logger/network_logger.dart";

class CollectionNetworkClient {
  static CollectionNetworkClient? _dioClient;
  static late Dio _dio;

  factory CollectionNetworkClient() {
    if (_dioClient == null) _dioClient = CollectionNetworkClient._internal();
    return _dioClient!;
  }

  CollectionNetworkClient._internal() {
    var config = Config.manager;
    final String baseUrl =
        config.getStringConfig(key: ConfigKeys.collectionBaseUrl);
    final String rsaKey = config.getStringConfig(key: ConfigKeys.rsaKey);
    final bool isEncryptionEnabled =
        config.getBoolConfig(key: ConfigKeys.isEncryptionEnabled);

    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(
            milliseconds: config.getIntConfig(key: ConfigKeys.connectTimeOut)),
        receiveTimeout: Duration(
            milliseconds: config.getIntConfig(key: ConfigKeys.receiveTimeOut)),
      ),
    );
    _dio.instrument();
    _dio.interceptors.add(AuthorizationInterceptor());
    _dio.interceptors.add(EncryptionInterceptor(
        isEncryptionEnabled: isEncryptionEnabled,
        analytics: FirebaseAnalytics.instance,
        rsaKey: rsaKey));
    _dio.interceptors.add(RequestQueueInterceptor());
    _dio.interceptors
        .add(ErrorInterceptor(analytics: FirebaseAnalytics.instance));
    _dio.interceptors.add(FirebasePerformanceInterceptor());
    //TODO Network Logger Remove it for Production Build
    _dio.interceptors.add(DioNetworkLogger());
  }

  Dio get dio => _dio;

  void dispose() {
    _dio.close();
  }
}
