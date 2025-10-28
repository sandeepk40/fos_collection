import "package:database/collection/data_sync/tables/ptp_mom_config_collections_data_db.dart";
import "package:database/collection/data_sync/tables/ptp_mom_disposition_data_db.dart";
import "package:database/collection/data_sync/tables/sme_ptp_mom_disposition_data_db.dart";

import "../models/ptp_mom_master_data_offline_resp.dart";
import "../../domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../models/ptp_mom_config_collections_data_response.dart";

class PTPMOMMasterDataEntityMapper {
  static int id = 0;
  static List<PTPMOMDispositionDataDB> mapToDispositionDbModel(
      List<DispositionDataOfflineModelEntity>? dispositionModel) {
    return dispositionModel!
        .map((e) => PTPMOMDispositionDataDB("${id++}", e.name, e.actionCode,
            subDispositionData: e.subDispositionDataEntity
                .map((e) => PTPMOMSubDispositionDataDB(
                      "${id++}",
                      e.name,
                      e.actionCode,
                      e.contactMode,
                      e.autoFollowupDays,
                      e.autoFollowupUnpaid,
                      e.autoFollowupMonthEnd,
                      e.enableSupervisorFlag,
                    ))
                .toList()))
        .toList();
  }

  static List<SMEPTPMOMDispositionDataDB> mapToSMEDispositionDbModel(
      List<DispositionDataOfflineModelEntity>? dispositionModel) {
    return dispositionModel!
        .map((e) => SMEPTPMOMDispositionDataDB("${id++}", e.name, e.actionCode,
            subDispositionData: e.subDispositionDataEntity
                .map((e) => SMEPTPMOMSubDispositionDataDB(
                      "${id++}",
                      e.name,
                      e.actionCode,
                      e.contactMode,
                      e.autoFollowupDays,
                      e.autoFollowupUnpaid,
                      e.autoFollowupMonthEnd,
                      e.enableSupervisorFlag,
                    ))
                .toList()))
        .toList();
  }

  static List<PTPMOMConfigCollectionsDataDB> mapToConfigListDbModel(
      PTPMOMConfigCollectionsDataEntity configListModel) {
    id = 0;
    return [
      PTPMOMConfigCollectionsDataDB("${id++}",
          configListData: configListModel.configDataEntity
                  ?.map((e) => ConfigurationsResponseListDataDB(
                      "${id++}", e.configName,
                      configValues: e.configListEntity ?? []))
                  .toList() ??
              [])
    ];
  }

  static List<DispositionDataOfflineModelEntity> mapToDispositionEntity(
      List<DispositionDataOfflineModelResp>? dispositionModel) {
    return dispositionModel!
        .map((e) => DispositionDataOfflineModelEntity(
            e.name ?? "",
            e.actionCode ?? "",
            (e.subDispositionData ??
                    [
                      SubDispositionDataOfflineModelResp(
                          name: "",
                          actionCode: "",
                          contactMode: "",
                          autoFollowupDays: 0,
                          autoFollowupUnpaid: false,
                          autoFollowupMonthEnd: false,
                          enableSupervisorFlag: false)
                    ])
                .map((e) => SubDispositionDataOfflineModelEntity(
                      e.name ?? "",
                      e.actionCode ?? "",
                      e.contactMode ?? "",
                      e.autoFollowupDays ?? 0,
                      e.autoFollowupUnpaid ?? false,
                      e.autoFollowupMonthEnd ?? false,
                      e.enableSupervisorFlag ?? false,
                    ))
                .toList()))
        .toList();
  }

  static List<ConfigurationsDataEntity> mapToConfigListEntity(
      List<ConfigurationsResponseList>? configListModel) {
    return configListModel!
        .map(
            (e) => ConfigurationsDataEntity(e.configName ?? "", e.configValues))
        .toList();
  }

  static List<ConfigurationsDataCommonEntity> mapToCommonCollectionsEntity(
      List<ConfigurationsResponseList>? configListModel, String configName) {
    ConfigurationsResponseList commonCollectionsList = configListModel!
        .firstWhere((element) => element.configName == configName);
    return commonCollectionsList.configValues
            ?.map((e) => ConfigurationsDataCommonEntity(e))
            .toList() ??
        [];
  }
}
