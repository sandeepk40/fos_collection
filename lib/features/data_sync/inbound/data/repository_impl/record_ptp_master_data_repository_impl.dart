import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_receipt_no_db.dart";
import "package:database/collection/data_sync/tables/ptp_mom_config_collections_data_db.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../../network/network_service.dart";
import "../../../../payment/data/model/receipt_number_res_model.dart";
import "../datasource/ptp_mom_master_data_api.dart";
import "../models/ptp_mom_config_collections_data_response.dart";
import "record_ptp_master_data_entity_mapper.dart";
import "../../domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../domain/repository/ptp_mom_master_data_repository.dart";
import "package:network/repository/models/result.dart";
import "../models/ptp_mom_master_data_offline_resp.dart";

class PTPMOMMasterDataRepositoryImpl implements PTPMOMMasterDataRepository {
  final PTPMOMMasterDataApi _ptpMomMasterDataApi;
  final PTPMOMMasterDataDBSource dataSource;
  final NetworkConnectivityInfo _networkInfo;

  PTPMOMMasterDataRepositoryImpl({
    required this.dataSource,
    PTPMOMMasterDataApi? ptpMomMasterDataApi,
    NetworkConnectivityInfo? networkInfo,
  })  : _ptpMomMasterDataApi = ptpMomMasterDataApi ??
            PTPMOMMasterDataApi(CollectionNetworkClient().dio),
        // CollectionNetworkClient().dio // DioHelper.getDioClientMockoon()
        _networkInfo = networkInfo ?? NetworkConnectivityInfo();

  @override
  Future<Result<PTPMOMMasterDataOfflineEntity>> fetchPtpMomMasterData() async {
    try {
      var dispositionData = dataSource.getDispositionData();
      if (dispositionData.isEmpty) {
        PTPMOMMasterDataOfflineResp response =
            await _ptpMomMasterDataApi.fetchPtpMomMasterData();
        switch (checkResponseStatus(response.status!.toLowerCase())) {
          case APIStatus.success:
            List<DispositionDataOfflineModelEntity> dispositionEntity =
                PTPMOMMasterDataEntityMapper.mapToDispositionEntity(
                    response.dispositionData);
            // Save into database
            final dispositionDbModel =
                PTPMOMMasterDataEntityMapper.mapToDispositionDbModel(
                    dispositionEntity);
            final dispositionDataResult =
                dataSource.storeDispositionData(dispositionDbModel);
            if (!dispositionDataResult) {
              return Result.apiFailure(kDispositionStorageFailure);
            }
            return Result.success(
                PTPMOMMasterDataOfflineEntity(dispositionEntity));
          case APIStatus.failure:
            FirebaseCrashlytics.instance.recordError(
                Exception(
                    "Record disposition master api failed for ${UserSessionInfo().userInfoEntity.name}: ${CommonUtils.getEmpCodeLastFourCharacters()}"),
                null,
                fatal: true);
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
                            e.name,
                            e.actionCode,
                            e.contactMode,
                            e.autoFollowupDays,
                            e.autoFollowupUnpaid,
                            e.autoFollowupMonthEnd,
                            e.enableSupervisorFlag))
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
      var configCollectionsData = dataSource.getConfigCollectionsData();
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

            final configCollectionsDataResult =
                dataSource.storeConfigCollectionsData(configCollectionsDbModel);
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
  Future<Result<String>> getReceiptNumbers({String? accountType}) async {
    List<CollectPaymentReceiptNoDB> autoFinReceiptNos =
        dataSource.getAllAutoFinUnassignedReceiptNo();
    List<CollectPaymentReceiptNoDB> finnOneReceiptNos =
        dataSource.getAllFinnOneUnassignedReceiptNo();
    var pendingAccountType = accountType;
    if (accountType?.isEmpty ?? true) {
      if (autoFinReceiptNos.length > 5 && finnOneReceiptNos.length > 5) {
        return Result.success(""); // pass which accountType you needed
      } else if (autoFinReceiptNos.length <= 5 &&
          finnOneReceiptNos.length <= 5) {
        pendingAccountType = accountType;
      } else if (autoFinReceiptNos.length <= 5) {
        pendingAccountType = ApiParamsConstants.autoFin;
      } else if (finnOneReceiptNos.length <= 5) {
        pendingAccountType = ApiParamsConstants.finnOne;
      }
    } else if (accountType == ApiParamsConstants.autoFin) {
      if (autoFinReceiptNos.isNotEmpty) {
        return Result.success(autoFinReceiptNos[0].receiptNo);
      }
    } else if (accountType == ApiParamsConstants.finnOne) {
      if (finnOneReceiptNos.isNotEmpty) {
        return Result.success(finnOneReceiptNos[0].receiptNo);
      }
    }

    if (await _networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ReceiptNumberResponseModel response = await _ptpMomMasterDataApi
          .getReceiptNumbers(accountType: pendingAccountType);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          var finOneList = response.data?.receiptNumbers?.finnOne ?? [];
          await dataSource.addAllFinnOneReceiptNo(allReceiptNo: finOneList);
          var autoFinList = response.data?.receiptNumbers?.autoFin ?? [];
          await dataSource.addAllAutoFinReceiptNo(allReceiptNo: autoFinList);
          if ((accountType?.isEmpty ?? true) &&
              finOneList.isNotEmpty &&
              autoFinList.isNotEmpty) {
            return Result.success("");
          } else if (accountType == ApiParamsConstants.finnOne &&
              finOneList.isNotEmpty) {
            return Result.success(finOneList[0]);
          } else if (accountType == ApiParamsConstants.autoFin &&
              autoFinList.isNotEmpty) {
            return Result.success(autoFinList[0]);
          } else {
            return Result.success("");
          }
        case APIStatus.failure:
          return Result.failure(
              response.errorResponse ?? ErrorResponse("", [kFailedText]));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<bool> updateReceiptNumbersAssigned(
      {required String receiptNumber}) async {
    return dataSource.updateReceiptNumbersAssigned(
        receiptNumber: receiptNumber);
  }
}
