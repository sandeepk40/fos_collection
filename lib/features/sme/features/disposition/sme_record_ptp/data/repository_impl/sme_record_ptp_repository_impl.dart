import "package:database/collection/data_sync/sme_ptp_mom_master_data_db_source_impl.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "package:network/repository/models/result.dart";

import "../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../core/utils/user_session_info.dart";
import "../../../../../../../network/network_service.dart";
import "../../../../../../data_sync/inbound/data/models/ptp_mom_master_data_offline_resp.dart";
import "../../../../../../data_sync/inbound/data/repository_impl/record_ptp_master_data_entity_mapper.dart";
import "../../../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../domain/repositories/sme_record_ptp_repository.dart";
import "../datasource/sme_ptp_mom_master_data_api.dart";

class SMEPTPMOMMasterDataRepositoryImpl
    implements SMEPTPMOMMasterDataRepository {
  final SMEPTPMOMMasterDataApi _ptpMomMasterDataApi;
  final SMEPTPMOMMasterDataDBSourceImpl dataSource;
  final NetworkConnectivityInfo _networkInfo;

  SMEPTPMOMMasterDataRepositoryImpl({
    required this.dataSource,
    SMEPTPMOMMasterDataApi? ptpMomMasterDataApi,
    NetworkConnectivityInfo? networkInfo,
  })  : _ptpMomMasterDataApi = ptpMomMasterDataApi ??
            SMEPTPMOMMasterDataApi(CollectionNetworkClient().dio),
        // CollectionNetworkClient().dio // DioHelper.getDioClientMockoon()
        _networkInfo = networkInfo ?? NetworkConnectivityInfo();

  @override
  Future<Result<PTPMOMMasterDataOfflineEntity>>
      fetchSMEPtpMomMasterData() async {
    try {
      if (await _networkInfo.isInternetAvailable() == false) {
        return Result.failure(ErrorResponse("", [noInternetConnection]));
      }

      var dispositionData = dataSource.getSmeDispositionData();
      if (dispositionData.isEmpty) {
        PTPMOMMasterDataOfflineResp response =
            await _ptpMomMasterDataApi.smefetchPtpMomMasterData(isSME: true);
        switch (checkResponseStatus(response.status!.toLowerCase())) {
          case APIStatus.success:
            List<DispositionDataOfflineModelEntity> dispositionEntity =
                PTPMOMMasterDataEntityMapper.mapToDispositionEntity(
                    response.dispositionData);
            final dispositionDbModel =
                PTPMOMMasterDataEntityMapper.mapToSMEDispositionDbModel(
                    dispositionEntity);
            final dispositionDataResult =
                dataSource.storeSmeDispositionData(dispositionDbModel);
            if (!dispositionDataResult) {
              return Result.apiFailure(kDispositionStorageFailure);
            }
            return Result.success(
                PTPMOMMasterDataOfflineEntity(dispositionEntity));
          case APIStatus.failure:
            FirebaseCrashlytics.instance.recordError(
                Exception(
                    "SME Record disposition master api failed for ${UserSessionInfo().userInfoEntity.name}:"),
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
}
