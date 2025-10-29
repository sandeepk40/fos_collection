import "dart:async";
import "dart:developer";
import "dart:isolate";

import "package:config/config.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "../../features/common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../features/data_sync/inbound/data/models/allocated_account_offline_resp.dart";
import "../../features/common/utils/logger_env_parsing.dart";
import "package:logger/logger.dart";
import "package:storage/storage.dart";
import "../../network/network_service.dart";
import "../../features/data_sync/inbound/data/datasource/allocated_accountsync_api.dart";

class Worker {
  final SendPort _commands;
  final ReceivePort _responses;
  final Map<int, Completer<Object?>> _activeRequests = {};
  int _idCounter = 0;
  bool _closed = false;

  Worker._(this._responses, this._commands) {
    _init();
    _responses.listen(_handleResponsesFromIsolate);
  }

  Future<void> _init() async {
    await initHive();
    await createBox("mm-fsl_local");
    await Firebase.initializeApp();

    await RemoteConfigRepositoryImpl().storeRemoteConfigData();

    Map<String, dynamic>? remoteConfigValues =
        await RemoteConfigRepositoryImpl().getRemoteConfigValues();
    Config.manager
        .setRemoteConfigValues(remoteConfigValues: remoteConfigValues ?? {});
    if (kReleaseMode) {
      FlutterError.onError =
          FirebaseCrashlytics.instance.recordFlutterFatalError;
    }
    final String env = Config.manager.getStringConfig(key: ConfigKeys.buildEnv);
    LoggerEnvironment environment = parseEnv(env);
    if (environment == LoggerEnvironment.dev ||
        environment == LoggerEnvironment.qa ||
        environment == LoggerEnvironment.uat ||
        environment == LoggerEnvironment.preprod) {
      Logger.setUpLogs(environment: environment, impl: LoggerImpl());
    } else {
      Logger.disableLogger();
    }
  }

  Future<Object?> parseJson(String message) async {
    if (_closed) throw StateError("Closed");
    final completer = Completer<Object?>.sync();
    final id = _idCounter++;
    _activeRequests[id] = completer;
    _commands.send((id, message));
    return completer.future;
  }

  Future<AllocatedAccountOfflineResp> makeApiCall(
      Map<String, dynamic> body) async {
    if (_closed) throw StateError("Closed");
    final completer = Completer<AllocatedAccountOfflineResp>.sync();
    final id = _idCounter++;
    _activeRequests[id] = completer;

    _commands.send((id, body));

    return completer.future;
  }

  static Future<Worker> spawn() async {
    // Create a receive port and add its initial message handler
    final initPort = RawReceivePort();
    final connection = Completer<(ReceivePort, SendPort)>.sync();
    initPort.handler = (initialMessage) {
      final commandPort = initialMessage as SendPort;
      connection.complete((
        ReceivePort.fromRawReceivePort(initPort),
        commandPort,
      ));
    };

    // Spawn the isolate.
    try {
      await Isolate.spawn(_startRemoteIsolate, (initPort.sendPort));
    } on Object {
      initPort.close();
      rethrow;
    }

    final (ReceivePort receivePort, SendPort sendPort) =
        await connection.future;

    return Worker._(receivePort, sendPort);
  }

  void _handleResponsesFromIsolate(dynamic message) {
    final (int id, Object? response) = message as (int, Object?);
    final completer = _activeRequests.remove(id)!;

    if (response is RemoteError) {
      log("Response with error....");
      completer.completeError(response);
    } else {
      completer.complete(response);
    }

    if (_closed && _activeRequests.isEmpty) _responses.close();
  }

  static void _handleCommandsToIsolate(
    ReceivePort receivePort,
    SendPort sendPort,
  ) {
    log("Command to Islate....");
    receivePort.listen((message) {
      if (message == "shutdown") {
        receivePort.close();
        return;
      }
      final (int id, dynamic data) = message as (int, dynamic);
      log("Making API Call...");
      _makeAPICall(data, sendPort, id);
    });
  }

  static Future<void> _makeAPICall(
      Map<String, dynamic> body, SendPort sendPort, int requestId) async {
    try {
      final token = body["token"];
      final pageNumber = body["pageNumber"];
      final pageSize = body["pageSize"];
      final userIds = body["userIds"];
      final lastSyncDate = body["lastSyncDate"];
      BackgroundIsolateBinaryMessenger.ensureInitialized(token);

      await initHive();
      await createBox("mm-fsl_local");
      await Firebase.initializeApp();

      await RemoteConfigRepositoryImpl().storeRemoteConfigData();

      Map<String, dynamic>? remoteConfigValues =
          await RemoteConfigRepositoryImpl().getRemoteConfigValues();

      Config.manager
          .setRemoteConfigValues(remoteConfigValues: remoteConfigValues ?? {});

      if (kReleaseMode) {
        FlutterError.onError =
            FirebaseCrashlytics.instance.recordFlutterFatalError;
      }
      final String env =
          Config.manager.getStringConfig(key: ConfigKeys.buildEnv);
      LoggerEnvironment environment = parseEnv(env);
      if (environment == LoggerEnvironment.dev ||
          environment == LoggerEnvironment.qa ||
          environment == LoggerEnvironment.uat ||
          environment == LoggerEnvironment.preprod) {
        Logger.setUpLogs(environment: environment, impl: LoggerImpl());
      } else {
        Logger.disableLogger();
      }

      final accountSyncApi =
          AllocatedAccountSyncApi(CollectionNetworkClient().dio);
      final response = await accountSyncApi.fetchAllocatedAccountsForOffline(
        userIds: userIds,
        pageNumber: pageNumber,
        pageSize: pageSize,
        isOffline: true,
        lastSyncDate: lastSyncDate,
      );
      sendPort.send((requestId, response));
    } catch (e) {
      sendPort.send((requestId, e.toString()));
    }
  }

  static void _startRemoteIsolate(SendPort sendPort) {
    final receivePort = ReceivePort();
    sendPort.send(receivePort.sendPort);
    _handleCommandsToIsolate(receivePort, sendPort);
  }

  void close() {
    if (!_closed) {
      _closed = true;
      _commands.send("shutdown");
      if (_activeRequests.isEmpty) _responses.close();
    }
  }
}
