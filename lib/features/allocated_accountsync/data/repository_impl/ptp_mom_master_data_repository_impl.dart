import "package:dio/dio.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_config_collections_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_config_collections_data_response.dart";
import "package:fos_collection/features/allocated_accountsync/data/repository_impl/ptp_mom_master_data_entity_mapper.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "package:network/repository/models/result.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../models/ptp_mom_master_data_offline_resp.dart";

class PTPMOMMasterDataRepositoryImpl implements PTPMOMMasterDataRepository {
  late final PTPMOMMasterDataApi _ptpMomMasterDataApi;
  late final PTPMOMMasterDataDBSource _pTPMOMMasterDataDBSource;

  PTPMOMMasterDataRepositoryImpl(
      [PTPMOMMasterDataApi? ptpMomMasterDataApi,
      PTPMOMMasterDataDBSource? pTPMOMMasterDataDBSource]) {
    _ptpMomMasterDataApi = ptpMomMasterDataApi ??
        PTPMOMMasterDataApi(
            CollectionNetworkClient().dio); // CollectionNetworkClient().dio // DioHelper.getDioClientMockoon()
    _pTPMOMMasterDataDBSource =
        pTPMOMMasterDataDBSource ?? PTPMOMMasterDataDBSourceImpl();
  }

  @override
  Future<Result<PTPMOMMasterDataOfflineEntity>> fetchPtpMomMasterData() async {
    try {
      var dispositionData = _pTPMOMMasterDataDBSource.getDispositionData();
      if (dispositionData.isEmpty) {
        PTPMOMMasterDataOfflineResp response =
            await _ptpMomMasterDataApi.fetchPtpMomMasterData();
        switch (checkResponseStatus(response.status!.toLowerCase())) {
          case APIStatus.success:
            List<DispositionDataOfflineModelEntity> dispositionEntity =
                PTPMOMMasterDataEntityMapper.mapToDispositionEntity(
                    response.data?.dispositionData);
            // Save into database
            final dispositionDbModel =
                PTPMOMMasterDataEntityMapper.mapToDispositionDbModel(
                    dispositionEntity);
            final dispositionDataResult = _pTPMOMMasterDataDBSource
                .storeDispositionData(dispositionDbModel);
            if (!dispositionDataResult) {
              return Result.apiFailure("Disposition Storage Failure");
            }
            return Result.success(
                PTPMOMMasterDataOfflineEntity(dispositionEntity));
          case APIStatus.failure:
            return Result.failure(response.errorResponse);
        }
      } else {
        List<DispositionDataOfflineModelEntity> dispositionEntity =
            dispositionData
                .map((e) => DispositionDataOfflineModelEntity(
                    e.name,
                    e.actionCode,
                    e.subDispositionData
                        .map((e) => SubDispositionDataOfflineModelEntity(
                            e.name, e.actionCode, e.contactMode))
                        .toList()))
                .toList();

        return Result.success(PTPMOMMasterDataOfflineEntity(dispositionEntity));
      }
    } on Exception catch (e) {
      return Result.apiFailure(e);
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<PTPMOMConfigCollectionsDataEntity>>
      fetchPtpMomConfigurationsData() async {
    try {
      var configCollectionsData =
          _pTPMOMMasterDataDBSource.getConfigCollectionsData();
      if (configCollectionsData.isEmpty) {
        PTPMOMConfigCollectionsDataResp response =
            await _ptpMomMasterDataApi.fetchPtpMomCollectionsData();
        switch (checkResponseStatus(response.status!.toLowerCase())) {
          case APIStatus.success:
            List<ConfigurationsDataEntity> configCollectionsEntity =
                PTPMOMMasterDataEntityMapper.mapToConfigListEntity(
                    response.data?.configList);

            List<ConfigurationsDataCommonEntity> vehicleWithEntity =
                PTPMOMMasterDataEntityMapper.mapToCommonCollectionsEntity(
                    response.data?.configList, kVehicleWithKey);

            List<ConfigurationsDataCommonEntity> proofOfVisitEntity =
                PTPMOMMasterDataEntityMapper.mapToCommonCollectionsEntity(
                    response.data?.configList, kProofOfVisitKey);

            List<ConfigurationsDataCommonEntity> personContactedEntity =
                PTPMOMMasterDataEntityMapper.mapToCommonCollectionsEntity(
                    response.data?.configList, kPersonContactedKey);

            // Save into database
            PTPMOMConfigCollectionsDataEntity dataEntity =
                PTPMOMConfigCollectionsDataEntity(
                    configDataEntity: configCollectionsEntity);
            final configCollectionsDbModel =
                PTPMOMMasterDataEntityMapper.mapToConfigListDbModel(dataEntity);

            final configCollectionsDataResult = _pTPMOMMasterDataDBSource
                .storeConfigCollectionsData(configCollectionsDbModel);
            if (!configCollectionsDataResult) {
              return Result.apiFailure(
                  "Config CollectionsData Storage Failure");
            }
            return Result.success(PTPMOMConfigCollectionsDataEntity(
                configDataEntity: configCollectionsEntity,
                vehicleWithDataEntity: vehicleWithEntity,
                personContactedDataEntity: personContactedEntity,
                proofOfVisitDataEntity: proofOfVisitEntity));
          case APIStatus.failure:
            return Result.failure(response.errorResponse);
        }
      }

      List<ConfigurationsDataCommonEntity> vehicleWithEntity =
          mapToDBModelCommonCollectionsEntity(
              configCollectionsData, kVehicleWithKey);
      List<ConfigurationsDataCommonEntity> proofOfVisitEntity =
          mapToDBModelCommonCollectionsEntity(
              configCollectionsData, kProofOfVisitKey);
      List<ConfigurationsDataCommonEntity> personContactedEntity =
          mapToDBModelCommonCollectionsEntity(
              configCollectionsData, kPersonContactedKey);

      return Result.success(PTPMOMConfigCollectionsDataEntity(
          vehicleWithDataEntity: vehicleWithEntity,
          personContactedDataEntity: personContactedEntity,
          proofOfVisitDataEntity: proofOfVisitEntity));
    } on Exception catch (e) {
      return Result.apiFailure(e);
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  static List<ConfigurationsDataCommonEntity>
      mapToDBModelCommonCollectionsEntity(
          List<PTPMOMConfigCollectionsDataDB>? configListModel,
          String configName) {
    if (configListModel != null) {
      PTPMOMConfigCollectionsDataDB collectionDB = configListModel.first;
      ConfigurationsResponseListDataDB configDB = collectionDB.configListData
          .firstWhere((element) => element.configName == configName);
      return configDB.configValues
              .map((e) => ConfigurationsDataCommonEntity(e))
              .toList() ??
          [];
    }
    return [];
  }
}
