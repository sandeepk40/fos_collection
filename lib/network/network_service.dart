import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:network/authorization/authorization_interceptor.dart";
import "package:network/encryption/encryption_interceptor.dart";
import "package:network/error_handler/error_interceptor.dart";
import "package:network/networkmanager/firebase_performance_interceptor.dart";
import "package:network_logger/network_logger.dart";

int DEVELOPER_CLICK_COUNT_VALUE = 0;
String USER_ID = "";

class CollectionNetworkClient {
  static CollectionNetworkClient? _dioClient;
  static late Dio _dio;
  late String _rsaKey;
  late bool isEncryptionEnabled;

  factory CollectionNetworkClient() {
    if (_dioClient == null) _dioClient = CollectionNetworkClient._internal();
    return _dioClient!;
  }

  CollectionNetworkClient._internal() {
    var config = Config.manager;
    late String baseUrl;

    baseUrl = "https://api-dev.mmfsl.com/collections/v1/"; //TODO config.get(ConfigKeys.collectionBaseUrl);.
    _rsaKey = config.get(ConfigKeys.rsaKey);
    isEncryptionEnabled =
    config.get(ConfigKeys.isEncryptionEnabled) == "false" ? false : true;

    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(
            milliseconds: int.parse(config.get(ConfigKeys.connectTimeOut))),
        receiveTimeout: Duration(
            milliseconds: int.parse(config.get(ConfigKeys.receiveTimeOut))),
      ),
    );

    _dio.interceptors.add(AuthorizationInterceptor());
    _dio.interceptors.add(EncryptionInterceptor(
        isEncryptionEnabled: isEncryptionEnabled, analytics: FirebaseAnalytics.instance, rsaKey: _rsaKey));
    _dio.interceptors.add(ErrorInterceptor(analytics: FirebaseAnalytics.instance));
    _dio.interceptors.add(FirebasePerformanceInterceptor());
    //TODO Network Logger Remove it for Production Build
    _dio.interceptors.add(DioNetworkLogger());
  }

  Dio get dio => _dio;
  void dispose() {
    _dio.close();
  }
}
