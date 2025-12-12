import "dart:async";
import "dart:io";
import "dart:isolate";
import "dart:developer" as developer;

import "package:config/config.dart";
import "package:database/collection/data_sync/tables/outbound_sync_event_db.dart";
import "package:database/collection/remote_config/remote_config_db_source_impl.dart";
import "package:database/collection/upload_debug/upload_debug_db_datasource.dart";
import "package:event_bus/event_bus.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:fos_logger/logger.dart";
import "package:network/networkmanager/http_override.dart";
import "../../../../claims/add_claims/data/datasource/add_claims_api.dart";
import "../../../../common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../../../common/services/domain/repository/remote_config_repository.dart";
import "../../../../common/services/remote_config/remote_config_manager.dart";
import "../../../../common/user/user_info_imports.dart";
import "../../../../common/utils/logger_env_parsing.dart";
import "../../../../non_customer_visit/data/data_source/non_customer_visit_api.dart";
import "non_customer_outbound_sync_event.dart";
import "post_event_outbound_sync_event.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:storage/storage.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../../core/utils/file_handler/file_system.dart";
import "../../../../accounts/account_details/data/datasource/remote/record_payment_print_api.dart";
import "../../../../common/services/data/datasource/common_service_api.dart";
import "../../../../common/services/data/respository_impl/common_service_repository_impl.dart";
import "../../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../../payment/data/datasource/remote/collect_payment_api.dart";
import "../../domain/repository/isolate_outbound_sync_manager.dart";
import "../../domain/repository/outbound_sync_manager.dart";
import "../models/isolated_network_config_model.dart";
import "media_upload_outbound_sync_event.dart";
import "outbound_sync_manager_impl.dart";
import "payment_outbound_sync_event.dart";
import "ptp_outbound_sync_event.dart";

class IsolateOutboundSyncManagerImpl implements IsolateOutboundSyncManager {
  final ConnectivityHelper _networkConnectivityInfo;
  final Future<void> Function(List<dynamic> args) _isolatedOutboundSyncCall;
  final RemoteConfigRepository _remoteConfigRepository;

  @override
  bool isIsolateRunning = false;

  @override
  IsolateOutboundSyncManagerDelegate? delegate;

  late Timer? _scheduleTimer;

  final int _schedulerPeriodInSecond;

  EventBus eventBus = EventBus();

  IsolateOutboundSyncManagerImpl({
    required ConnectivityHelper networkConnectivityInfo,
    int? schedulerPeriodInSecond,
    required Future<void> Function(List<dynamic> args) isolatedOutboundSyncCall,
    RemoteConfigRepository? remoteConfigRepository,
  })  : _networkConnectivityInfo = networkConnectivityInfo,
        _schedulerPeriodInSecond =
            schedulerPeriodInSecond ?? kOutboundSynPeriodInSecond,
        _isolatedOutboundSyncCall = isolatedOutboundSyncCall,
        _remoteConfigRepository = remoteConfigRepository ??
            RemoteConfigRepositoryImpl(
                remoteConfigDataDBSource: RemoteConfigDataDBSourceImpl(
                    buildNumber: databaseSchemaVersion),
                remoteConfigManager: RemoteConfigManager.shared) {
    startOutboundSyncScheduler();

    _networkConnectivityInfo.listenConnectivity((isOnline) {
      if (isOnline) {
        executeOutbound();
      }
    });
  }

  @override
  Future<void> dispose() async {
    _stopOutboundSyncScheduler();
    await _networkConnectivityInfo.dispose();
  }

  @override
  StreamSubscription? setObserver(Function(OutboundSyncStatus)? closure) {
    if (closure != null) {
      StreamSubscription subscription =
          eventBus.on<OutboundSyncStatus>().listen(closure);
      return subscription;
    }
    return null;
  }

  @override
  void startOutboundSyncScheduler() {
    developer.log("Start scheduler", name: "Outbound Sync");
    _scheduleTimer = Timer.periodic(
      Duration(seconds: _schedulerPeriodInSecond),
      (Timer timer) async {
        if (await _networkConnectivityInfo.isNetworkConnected()) {
          executeOutbound();
        }
      },
    );
  }

  void _stopOutboundSyncScheduler() {
    developer.log("Stop scheduler", name: "Outbound Sync");
    _scheduleTimer?.cancel();
    _scheduleTimer = null;
  }

  @override
  Future<void> executeOutbound() async {
    if (!isIsolateRunning) {
      isIsolateRunning = true;

      List<OutboundSyncEventDB> pendingSyncEvents =
          OutboundSyncEventDBSourceImpl(buildNumber: databaseSchemaVersion)
              .getPendingSyncEvents();
      if (pendingSyncEvents.isEmpty) {
        delegate?.onSyncAlreadyCompleted();
        _syncStopped();
        eventBus.fire(OutboundSyncStatus.alreadySynced);
        isIsolateRunning = false;
        return;
      }

      var configModel = IsolatedNetworkConfigModel(
        databaseVersion: databaseSchemaVersion,
      );
      RootIsolateToken rootIsolateToken = RootIsolateToken.instance!;

      ReceivePort receivePort = ReceivePort();
      final isolate = await Isolate.spawn(_isolatedOutboundSyncCall, [
        receivePort.sendPort,
        configModel.toJson(),
        rootIsolateToken,
      ]);

      receivePort.listen((message) {
        if (message is OutboundSyncStatus) {
          switch (message) {
            case OutboundSyncStatus.started:
              delegate?.onSyncStarted();
              break;
            case OutboundSyncStatus.finished:
              delegate?.onSyncCompleted();
              _syncStopped();
              break;
            case OutboundSyncStatus.failed:
              delegate?.onSyncFailed();
              break;
            case OutboundSyncStatus.alreadySynced:
              delegate?.onSyncAlreadyCompleted();
              _syncStopped();
              break;
            case OutboundSyncStatus.inProgress:
              break;
          }
          eventBus.fire(message);
        }
        if (message is bool) {
          isIsolateRunning = false;
          receivePort.close();
          isolate.kill();
        }
      });
    } else {
      eventBus.fire(OutboundSyncStatus.inProgress);
      delegate?.onSyncInProgress();
    }
  }

  Future<void> _syncStopped() async {
    _stopOutboundSyncScheduler();
    await _remoteConfigRepository.storeRemoteConfigData();
  }
}

class InitiateOutboundSync {
  static Future<void> executeOutboundStart(List<dynamic> args) async {
    SendPort sendPort = args[0];
    IsolatedNetworkConfigModel configModel =
        IsolatedNetworkConfigModel.fromJson(args[1]);
    RootIsolateToken rootIsolateToken = args[2];
    // Register the background isolate with the root isolate.
    BackgroundIsolateBinaryMessenger.ensureInitialized(rootIsolateToken);

    /**/
    await initHive();
    await createBox("mm-fsl_local");
    await Firebase.initializeApp();
    // await RemoteConfigRepositoryImpl().storeRemoteConfigData();

    // Map<String, dynamic>? remoteConfigValues =
    //     await RemoteConfigRepositoryImpl().getRemoteConfigValues();
    // Config.manager
    //     .setRemoteConfigValues(remoteConfigValues: remoteConfigValues ?? {});

    // Enabling SSL Pinning
    HttpOverrides.global = MyHttpOverrides();

    final remoteConfigService = RemoteConfigManager.shared;
    final remoteConfigValues = await remoteConfigService.getAll();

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

    //NOTE: Only NotificationCenter() inside error handler in networkService is not handled yet.
    /**/

    OutboundSyncEventDBSource dataSource =
        OutboundSyncEventDBSourceImpl(buildNumber: configModel.databaseVersion);
    var dio = CollectionNetworkClient().dio;
    RecordPtpApi recordPtpApi = RecordPtpApi(dio);
    RecordPrintApi recordPrintApi = RecordPrintApi(dio);
    AddClaimsApi addClaimsApi = AddClaimsApi(dio);
    CollectPaymentApi collectPaymentApi = CollectPaymentApi(dio);
    NonCustomerVisitApi nonCustomerVisitApi = NonCustomerVisitApi(dio);
    FileHandler fileHandler = FileHandler(fileSystem: FileSystem());
    var commonServiceRepository = CommonServiceRepositoryImpl(
        commonServiceApi: CommonServiceApi(dio),
        uploadDebugDbDataSource: UploadDebugDbDataSourceImpl(
            buildNumber: configModel.databaseVersion));
    OutboundSyncManager manager = OutboundSyncManagerImpl(
      dbSource: dataSource,
      mediaUploadOutboundSyncEvent: MediaUploadOutboundSyncEventImpl(
        dbSource: dataSource,
        recordPtpApi: recordPtpApi,
        fileHandler: fileHandler,
        commonServiceRepository: commonServiceRepository,
      ),
      postEventOutboundSyncEvent: PostEventOutboundSyncEventImpl(
        dbSource: dataSource,
        recordPrintApi: recordPrintApi,
        addClaimsApi: addClaimsApi,
        commonServiceRepository: commonServiceRepository,
      ),
      ptpOutboundSyncEvent: PtpOutboundSyncEventImpl(
        dbSource: dataSource,
        recordPtpApi: recordPtpApi,
        fileHandler: fileHandler,
        commonServiceRepository: commonServiceRepository,
      ),
      paymentOutboundSyncEvent: PaymentOutboundSyncEventImpl(
        dbSource: dataSource,
        recordPtpApi: recordPtpApi,
        paymentApi: collectPaymentApi,
        fileHandler: fileHandler,
        commonServiceRepository: commonServiceRepository,
      ),
      nonCustomerVisitOutboundSyncEvent: NonCustomerVisitOutboundSyncEventImpl(
        dbSource: dataSource,
        api: nonCustomerVisitApi,
      ),
    );
    developer.log("Start sync time = ${DateTime.now()}", name: "Outbound Sync");
    await manager.execute(sendInfo: (status) {
      sendPort.send(status);
    });
    developer.log("End sync time = ${DateTime.now()}", name: "Outbound Sync");
    sendPort.send(true);
  }
}
