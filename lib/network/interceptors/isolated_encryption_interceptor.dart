import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:logger/logger.dart";
import "package:network/assets/constants.dart";

import "isolated_payload_decrypter.dart";
import "isolated_payload_encrypter.dart";
import "../isolated_logger.dart" as Logger;

class IsolatedEncryptionInterceptor extends Interceptor {
  final String _rsaKey;
  final bool isEncryptionEnabled;
  final FirebaseAnalytics? analytics;
  static const int maxLogDataSize = 500;

  IsolatedEncryptionInterceptor(
      {required String rsaKey,
      this.isEncryptionEnabled = true,
      required this.analytics})
      : _rsaKey = rsaKey;

  bool cryptoEnabled() {
    return isEncryptionEnabled;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    var payload = options.data;
    Logger.log(
        level: FOSLogLevel.info,
        module: "Encryption",
        message: "===== Body (Un-Encrypted) =========");
    dynamic logData = removeBase64DataForLogging(options.data);
    Logger.log(
        level: FOSLogLevel.debug,
        module: "Encryption",
        message: logData.toString());
    if (cryptoEnabled()) {
      var payloadEncrypter = IsolatedPayloadEncrypter(rsaKey: _rsaKey);
      options.extra[AES_KEY] = payloadEncrypter.unencryptedAESKey;
      options.extra[unencryptedPayload] = logData;
      options.headers[X_ENCRYPTION_KEY] = payloadEncrypter.encryptedAESKey;

      if (options.data.runtimeType != Null) {
        payload = payloadEncrypter.encryptedPayload(payload: options.data);
      }
    }
    if (payload != null) {
      options.data = {"requestEncryptedData": payload};
    }

    Logger.log(
        level: FOSLogLevel.debug,
        module: "Encryption",
        message:
            "Encryption keys: ${options.headers.toString()}, AES_KEY: $AES_KEY");
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    response.data = response.data["responseEncryptedData"];
    if (cryptoEnabled()) {
      var aesKey = response.requestOptions.extra[AES_KEY];
      var payloadDecrypter = IsolatedPayloadDecrypter(aesKey: aesKey);
      try {
        bool isDocDownload =
            response.requestOptions.path.contains("/api/v1/documents") &&
                response.requestOptions.method == "GET";

        final decryptedData = payloadDecrypter.decryptPayload(
            payload: response.data,
            completion: (map) {
              final decryptedData = map;
              response.data = decryptedData;
              super.onResponse(response, handler);
            },
            isAsync: isDocDownload);
        response.data = decryptedData;
        Logger.log(
            level: FOSLogLevel.info,
            module: "NETWORK",
            message: "Payload decryption successful");
        if (isDocDownload == false) {
          super.onResponse(response, handler);
        }
      } catch (e, s) {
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
            message:
                "Url: ${response.realUri.toString()}, Headers: ${response.requestOptions.headers.toString()}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "UNENCRYPTED REQUEST BODY: ${response.requestOptions.extra[unencryptedPayload]}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "ENCRYPTED REQUEST BODY: ${response.requestOptions.data?["requestEncryptedData"]}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "Payload decryption Failed on data: ${response.data.toString()}");

        analytics
            ?.logEvent(name: "NETWORK_SUCCESS_DECRYPTION_FAILED", parameters: {
          "path": response.requestOptions.uri.toString(),
          "headers": response.requestOptions.headers.toString(),
          "http_status_code": response.statusCode,
          "user_id": response.requestOptions.extra["USER_ID"],
          "error": e.toString(),
          "stacktrace": s.toString()
        });
        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "========= Payload Decryption Failure Ended, AES: ${aesKey.toString()} =========");

        super.onResponse(response, handler);
      }
    }
  }

  dynamic removeBase64DataForLogging(dynamic data) {
    if (data == null) {
      return data;
    }
    try {
      Map<dynamic, dynamic> mapData = Map<dynamic, dynamic>.from(data);
      return removeBase64(mapData: mapData, logData: {});
    } catch (_) {
      return data;
    }
  }

  Map<dynamic, dynamic> removeBase64(
      {required Map<dynamic, dynamic> mapData,
      required Map<dynamic, dynamic> logData}) {
    for (MapEntry entry in mapData.entries) {
      if (entry.value is String) {
        String value = entry.value;
        if (value.length > maxLogDataSize) {
          logData[entry.key] = "Data size ${value.length / (1024 * 1024)} mb";
        } else {
          logData[entry.key] = entry.value;
        }
      } else if (entry.value is Map) {
        Map<dynamic, dynamic> subData = {};
        logData[entry.key] = subData;
        removeBase64(mapData: entry.value, logData: subData);
      } else {
        logData[entry.key] = entry.value;
      }
// ^[a-zA-Z0-9+\r\n]+={0,2}$
    }
    return logData;
  }
}
