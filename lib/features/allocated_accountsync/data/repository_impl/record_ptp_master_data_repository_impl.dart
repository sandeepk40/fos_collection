import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../payment/data/model/receipt_number_res_model.dart";
import "../datasource/ptp_mom_master_data_api.dart";
import "../datasource/ptp_mom_master_data_db_source_impl.dart";
import "../models/collect_payment_receipt_no_db.dart";
import "../models/ptp_mom_config_collections_data_db.dart";
import "../models/ptp_mom_config_collections_data_response.dart";
import "record_ptp_master_data_entity_mapper.dart";
import "../../domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../domain/repository/ptp_mom_master_data_repository.dart";
import "package:network/repository/models/result.dart";
import "../../../../network/network_service.dart";
import "../models/ptp_mom_master_data_offline_resp.dart";

class PTPMOMMasterDataRepositoryImpl implements PTPMOMMasterDataRepository {
  late final PTPMOMMasterDataApi _ptpMomMasterDataApi;
  late final PTPMOMMasterDataDBSource _pTPMOMMasterDataDBSource;
  late final NetworkConnectivityInfo _networkInfo;

  PTPMOMMasterDataRepositoryImpl([
    PTPMOMMasterDataApi? ptpMomMasterDataApi,
    PTPMOMMasterDataDBSource? pTPMOMMasterDataDBSource,
    NetworkConnectivityInfo? networkInfo,
  ]) {
    _ptpMomMasterDataApi = ptpMomMasterDataApi ??
        PTPMOMMasterDataApi(CollectionNetworkClient()
            .dio); // CollectionNetworkClient().dio // DioHelper.getDioClientMockoon()
    _pTPMOMMasterDataDBSource =
        pTPMOMMasterDataDBSource ?? PTPMOMMasterDataDBSourceImpl();
    _networkInfo = networkInfo ?? NetworkConnectivityInfo();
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
              return Result.apiFailure(kDispositionStorageFailure);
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
              return Result.apiFailure(kConfigCollectionsDataStorageFailure);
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
          .toList();
    }
    return [];
  }

  @override
  Future<Result<String>> getReceiptNumber() async {
    List<CollectPaymentReceiptNoDB> receiptNos =
        _pTPMOMMasterDataDBSource.getAllUnassignedReceiptNo();
    if (receiptNos.length > 5) {
      return Result.success(receiptNos[0].receiptNo);
    }

    if (await _networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ReceiptNumberResponseModel response =
          await _ptpMomMasterDataApi.getReceiptNumber(requestType: ""); //TODO: requestType need to set
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          var list = response.data?.receiptNumbers ?? [];
          _pTPMOMMasterDataDBSource.addAllReceiptNo(allReceiptNo: list);
          if (list.isNotEmpty) {
            return Result.success(list[0]);
          } else {
            return Result.failure(ErrorResponse("", [kFailedText]));
          }
        case APIStatus.failure:
          return Result.failure(response.errorResponse ??
              ErrorResponse("", [kFailedText]));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
