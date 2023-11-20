import "package:dio/dio.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/allocated_accountsync/data/repository_impl/ptp_mom_master_data_entity_mapper.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/network/network_client.dart";

import "package:network/repository/models/result.dart";
import "../../../../core/utils/network_helper.dart";
import "../models/ptp_mom_master_data_offline_resp.dart";

class PTPMOMMasterDataRepositoryImpl implements PTPMOMMasterDataRepository {
  late final PTPMOMMasterDataApi _ptpMomMasterDataApi;
  late final PTPMOMMasterDataDBSource _pTPMOMMasterDataDBSource;

  PTPMOMMasterDataRepositoryImpl(
      [PTPMOMMasterDataApi? ptpMomMasterDataApi,
      PTPMOMMasterDataDBSource? pTPMOMMasterDataDBSource]) {
    _ptpMomMasterDataApi = ptpMomMasterDataApi ??
        PTPMOMMasterDataApi(DioHelper.getDioClientMockoon()); //CollectionNetworkClient().dio
    _pTPMOMMasterDataDBSource =
        pTPMOMMasterDataDBSource ?? PTPMOMMasterDataDBSourceImpl();
  }

  @override
  Future<Result<PTPMOMMasterDataOfflineEntity>> fetchPtpMomMasterData() async {
    try {
      var dispositionData = _pTPMOMMasterDataDBSource.getDispositionData();
      var personContactData = _pTPMOMMasterDataDBSource.getPersonContactData();
      var vehicleWithData = _pTPMOMMasterDataDBSource.getVehicleWithData();
      if (dispositionData.isEmpty ||
          personContactData.isEmpty ||
          vehicleWithData.isEmpty) {
        PTPMOMMasterDataOfflineResp response =
            await _ptpMomMasterDataApi.fetchPtpMomMasterData();
        switch (checkResponseStatus(response.status!.toLowerCase())) {
          case APIStatus.success:
            List<DispositionDataOfflineModelEntity> dispositionEntity =
                PTPMOMMasterDataEntityMapper.mapToDispositionEntity(
                    response.data?.dispositionData);
            List<PTPMOMCommonDataOfflineModelEntity> personContactedEntity =
                PTPMOMMasterDataEntityMapper.mapToPersonContactEntity(
                    response.data?.personContactedData);
            List<PTPMOMCommonDataOfflineModelEntity> vehicleWithEntity =
                PTPMOMMasterDataEntityMapper.mapToVehicleWithEntity(
                    response.data?.vehicleWithData);
            // Save into database
            final dispositionDbModel =
                PTPMOMMasterDataEntityMapper.mapToDispositionDbModel(
                    dispositionEntity);
            final personContactDbModel =
                PTPMOMMasterDataEntityMapper.mapToPersonContactDbModel(
                    personContactedEntity);
            final VehicleWithDbModel =
                PTPMOMMasterDataEntityMapper.mapToVehicleWithDbModel(
                    vehicleWithEntity);
            final dispositionDataResult = _pTPMOMMasterDataDBSource
                .storeDispositionData(dispositionDbModel);
            final personContactedDataResult = _pTPMOMMasterDataDBSource
                .storePersonContactData(personContactDbModel);
            final vehicleWithDataResult = _pTPMOMMasterDataDBSource
                .storeVehicleWithData(VehicleWithDbModel);
            if (!dispositionDataResult || !personContactedDataResult || !vehicleWithDataResult) {
              String masterData="";
              masterData += !dispositionDataResult ? "Disposition ":"";
              masterData += !personContactedDataResult ? "PersonContacted ":"";
              masterData += !vehicleWithDataResult ? "VehicleWith ":"";
              return Result.apiFailure("$masterData Data Storage Failure");
            }
            return Result.success(PTPMOMMasterDataOfflineEntity(
                dispositionEntity, personContactedEntity, vehicleWithEntity));
          case APIStatus.failure:
            return Result.failure(response.errorResponse);
        }
      } else {
        List<DispositionDataOfflineModelEntity> dispositionEntity =
            dispositionData
                .map((e) => DispositionDataOfflineModelEntity(
                    e.name,
                    e.subDispositionData
                        .map((e) => SubDispositionDataOfflineModelEntity(
                            e.name, e.contactMode))
                        .toList()))
                .toList();

        List<PTPMOMCommonDataOfflineModelEntity> personContactedEntity =
            personContactData
                .map((e) => PTPMOMCommonDataOfflineModelEntity(e.name))
                .toList();
        List<PTPMOMCommonDataOfflineModelEntity> vehicleWithEntity =
            vehicleWithData
                .map((e) => PTPMOMCommonDataOfflineModelEntity(e.name))
                .toList();
        return Result.success(PTPMOMMasterDataOfflineEntity(
            dispositionEntity, personContactedEntity, vehicleWithEntity));
      }
    } on Exception catch (e) {
      return Result.apiFailure(e);
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
