import "package:database/collection/remote_config/remote_config_db_source_impl.dart";
import "package:database/collection/remote_config/tables/remote_config_data.dart";
import "package:flutter/foundation.dart";
import "package:network/repository/models/result.dart";
import "package:realm/realm.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../domain/entity/remote_config_entity.dart";
import "../../domain/repository/remote_config_repository.dart";
import "../../remote_config/remote_config_service.dart";

class RemoteConfigRepositoryImpl extends RemoteConfigRepository {
  late RemoteConfigService remoteConfigManager;
  late RemoteConfigDataDBSource remoteConfigDataDBSource;

  RemoteConfigRepositoryImpl(
      {RemoteConfigService? remoteConfigManager,
      RemoteConfigDataDBSource? remoteConfigDataDBSource}) {
    this.remoteConfigManager = remoteConfigManager ?? RemoteConfigService();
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
          remoteConfigManager.getAll();
      if (kDebugMode) {
        print("the remote config values are -->$remoteConfigValues");
      }
      final remoteConfigData =
          await remoteConfigDataDBSource.storeRemoteConfigData(
              remoteConfigData: RemoteConfigData(ObjectId(),
                  forceUpdate: remoteConfigValues["ForceUpdate"],
                  enableRootDetection:
                      remoteConfigValues["Enable_Root_Detection"],
                  forceUpdateTitle: remoteConfigValues["ForceUpdateTitle"],
                  fosAppMaintanceMode:
                      remoteConfigValues["Fos_App_MaintanceMode"],
                  fosAppVersion: remoteConfigValues["Fos_AppVersion"],
                  maintanceTitle: remoteConfigValues["MaintanceTitle"],
                  offlineMode: remoteConfigValues["Offline_Mode"],
                  refreshCollectionData:
                      remoteConfigValues["Refresh_collection_Data"]));
      if (!remoteConfigData) {
        return Result.apiFailure("Remote config data storage failure");
      }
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
        offlineMode: remoteConfigData?.offlineMode);
  }
}
