import "package:database/collection/remote_config/remote_config_db_source_impl.dart";
import "package:database/collection/remote_config/tables/remote_config_data.dart";
import "package:flutter/foundation.dart";
import "package:network/repository/models/result.dart";
import "package:realm/realm.dart";
import "package:storage/storage_manager.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../domain/entity/remote_config_entity.dart";
import "../../domain/repository/remote_config_repository.dart";
import "../../remote_config/remote_config_constants.dart";
import "../../remote_config/remote_config_manager.dart";

class RemoteConfigRepositoryImpl extends RemoteConfigRepository {
  late RemoteConfigManager remoteConfigService;
  late RemoteConfigDataDBSource remoteConfigDataDBSource;

  RemoteConfigRepositoryImpl(
      {RemoteConfigManager? remoteConfigManager,
      RemoteConfigDataDBSource? remoteConfigDataDBSource}) {
    remoteConfigService = remoteConfigManager ?? RemoteConfigManager.shared;
    this.remoteConfigDataDBSource = remoteConfigDataDBSource ??
        RemoteConfigDataDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<RemoteConfigEntity> getRemoteConfigData() async {
    try {
      RemoteConfigData? remoteConfigData =
          remoteConfigDataDBSource.getRemoteConfigData();
      return _fetchRemoteConfigData(remoteConfigData);
    } catch (_) {
      return RemoteConfigEntity();
    }
  }

  @override
  Future<Result<bool>> storeRemoteConfigData() async {
    try {
      final Map<String, dynamic> remoteConfigValues =
          await remoteConfigService.getAll();
      debugPrint("the remote config values are -->$remoteConfigValues");

      final remoteConfigData = await remoteConfigDataDBSource.storeRemoteConfigData(
          remoteConfigData: RemoteConfigData(ObjectId(),
              forceUpdate:
                  remoteConfigValues[RemoteConfigConstants.kForceUpdate],
              enableRootDetection: remoteConfigValues[
                  RemoteConfigConstants.kEnableRootDetection],
              forceUpdateTitle:
                  remoteConfigValues[RemoteConfigConstants.kForceUpdateTitle],
              fosAppMaintanceMode: remoteConfigValues[
                  RemoteConfigConstants.kFosAppMaintanceMode],
              fosAppVersion:
                  remoteConfigValues[RemoteConfigConstants.kFosAppVersion],
              maintanceTitle:
                  remoteConfigValues[RemoteConfigConstants.kMaintanceTitle],
              offlineMode:
                  remoteConfigValues[RemoteConfigConstants.kOfflineMode],
              refreshCollectionData: remoteConfigValues[
                  RemoteConfigConstants.kRefreshCollectionData],
              enableDaemonApp:
                  remoteConfigValues[RemoteConfigConstants.kEnableDaemonApp],
              demonAppVersion:
                  remoteConfigValues[RemoteConfigConstants.kDemonAppVersion],
              cashDueDayMaxLimit:
                  remoteConfigValues[RemoteConfigConstants.kCashDueDayMaxLimit],
              chequeDdDueDayMaxLimit: remoteConfigValues[
                  RemoteConfigConstants.kChequeDdDueDayMaxLimit],
              isAppInaccessible:
                  remoteConfigValues[RemoteConfigConstants.kIsAppInaccessible],
              sourceOfFundAmountCash: remoteConfigValues[
                  RemoteConfigConstants.ksourceOfFundAmountCash],
              sourceOfFundAmountCheque: remoteConfigValues[
                  RemoteConfigConstants.ksourceOfFundAmountcheque],
              sourceOfFundAmountDD: remoteConfigValues[
                  RemoteConfigConstants.ksourceOfFundAmountDD],
              sourceOfFundAmountDynamicQR: remoteConfigValues[RemoteConfigConstants.ksourceOfFundAmountDynamicQR],
              pddUrl: remoteConfigValues[RemoteConfigConstants.kpddUrl],
              shouldEnableLockUser: remoteConfigValues[RemoteConfigConstants.kEnableLockUser],
              broadcastMessage: remoteConfigValues[RemoteConfigConstants.kBroadCastMessage],
              isBroadCastEnable: remoteConfigValues[RemoteConfigConstants.kisBroadCastEnable],
              broadCastVersion: remoteConfigValues[RemoteConfigConstants.kBroadCastVersion],
              resignedDays: remoteConfigValues[RemoteConfigConstants.resignedDays],
              enableSsoOTPLoginFlow: remoteConfigValues[RemoteConfigConstants.enableSsoOTPLoginFlow]));
      kOTPExpiryDuration =
          remoteConfigValues[RemoteConfigConstants.kOtpTimeOut];
      if (!remoteConfigData) {
        return Result.apiFailure("Remote config data storage failure");
      }
      Storage.secureManager.setItem(
          key: RemoteConfigConstants.kDemonRSAKey,
          value: remoteConfigValues[RemoteConfigConstants.kDemonRSAKey]);
      Storage.secureManager.setItem(
          key: RemoteConfigConstants.enableSsoOTPLoginFlow,
          value:
              remoteConfigValues[RemoteConfigConstants.enableSsoOTPLoginFlow]);
      Storage.secureManager.setItem(
          key: RemoteConfigConstants.kDemonClientId,
          value: remoteConfigValues[RemoteConfigConstants.kDemonClientId]);
      Storage.secureManager.setItem(
          key: RemoteConfigConstants.kDemonClientSecret,
          value:
              "8WPMROaobaXmjmJfCCSLl14FCv5mFaje5qz8iVoGkHe04uDbw4z8yfuZfipvQHza"); //remoteConfigValues[RemoteConfigConstants.kDemonClientSecret]);
      Storage.secureManager.setItem(
          key: RemoteConfigConstants.kSmsNumber,
          value:
              remoteConfigValues[RemoteConfigConstants.kSmsNumber].toString());
      return Result.success(true);
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  RemoteConfigEntity _fetchRemoteConfigData(
      RemoteConfigData? remoteConfigData) {
    return RemoteConfigEntity(
        refreshCollectionData: remoteConfigData?.refreshCollectionData,
        fosAppVersion: remoteConfigData?.fosAppVersion,
        fosAppMaintanceMode: remoteConfigData?.fosAppMaintanceMode,
        forceUpdateTitle: remoteConfigData?.forceUpdateTitle,
        enableRootDetection: remoteConfigData?.enableRootDetection,
        forceUpdate: remoteConfigData?.forceUpdate,
        maintanceTitle: remoteConfigData?.maintanceTitle,
        offlineMode: remoteConfigData?.offlineMode,
        enableDaemonApp: remoteConfigData?.enableDaemonApp,
        demonAppVersion: remoteConfigData?.demonAppVersion?.toInt(),
        cashDueDayMaxLimit: remoteConfigData?.cashDueDayMaxLimit?.toInt(),
        chequeDdDueDayMaxLimit:
            remoteConfigData?.chequeDdDueDayMaxLimit?.toInt(),
        isAppInaccessible: remoteConfigData?.isAppInaccessible,
        sourceOfFundAmountCash:
            remoteConfigData?.sourceOfFundAmountCash?.toInt(),
        sourceOfFundAmountCheque:
            remoteConfigData?.sourceOfFundAmountCheque?.toInt(),
        sourceOfFundAmountDD: remoteConfigData?.sourceOfFundAmountDD?.toInt(),
        sourceOfFundAmountDynamicQR:
            remoteConfigData?.sourceOfFundAmountDynamicQR?.toInt(),
        pddUrl: remoteConfigData?.pddUrl,
        shouldEnableLockUser: remoteConfigData?.shouldEnableLockUser,
        broadCastMessage: remoteConfigData?.broadcastMessage,
        isBroadCastEnable: remoteConfigData?.isBroadCastEnable,
        broadCastVersion: remoteConfigData?.broadCastVersion,
        resignedDays: remoteConfigData?.resignedDays,
        enableSsoOTPLoginFlow: remoteConfigData?.enableSsoOTPLoginFlow);
  }

  @override
  Future<Map<String, dynamic>?> getRemoteConfigValues() async {
    Map<String, dynamic>? remoteConfigValues;
    try {
      remoteConfigValues = await remoteConfigService.getAll();
      return remoteConfigValues;
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
