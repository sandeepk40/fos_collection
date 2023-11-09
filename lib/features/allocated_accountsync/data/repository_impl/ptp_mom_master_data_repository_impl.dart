import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/allocated_accountsync/data/repository_impl/ptp_mom_master_data_entity_mapper.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/network/network_client.dart";

import "package:network/repository/models/result.dart";
import "../models/ptp_mom_master_data_offline_resp.dart";

class PTPMOMMasterDataRepositoryImpl implements PTPMOMMasterDataRepository {
  late final PTPMOMMasterDataApi _ptpMomMasterDataApi;
  late final PTPMOMMasterDataDBSource _pTPMOMMasterDataDBSource;

  PTPMOMMasterDataRepositoryImpl(
      [PTPMOMMasterDataApi? ptpMomMasterDataApi,
      PTPMOMMasterDataDBSource? pTPMOMMasterDataDBSource]) {
    _ptpMomMasterDataApi = ptpMomMasterDataApi ??
        PTPMOMMasterDataApi(CollectionNetworkClient().dio);
    _pTPMOMMasterDataDBSource =
        pTPMOMMasterDataDBSource ?? PTPMOMMasterDataDBSourceImpl();
  }

  @override
  Future<Result<PTPMOMMasterDataOfflineEntity>> fetchPtpMomMasterData() async {
    try {
      if (_pTPMOMMasterDataDBSource.getDispositionData().isEmpty &&
          _pTPMOMMasterDataDBSource.getPersonContactData().isEmpty &&
          _pTPMOMMasterDataDBSource.getVehicleWithData().isEmpty) {
        PTPMOMMasterDataOfflineResp response =
            await _ptpMomMasterDataApi.fetchPtpMomMasterData();
        switch (checkResponseStatus(response.status!.toLowerCase())) {
          case APIStatus.success:
            List<DispositionDataOfflineModelEntity> dispositionEntity =
                PTPMOMMasterDataEntityMapper.mapToDispositionEntity(
                    response.data?.dispositionData);
            List<PersonContactedDataOfflineModelEntity> personContactedEntity =
                PTPMOMMasterDataEntityMapper.mapToPersonContactEntity(
                    response.data?.personContactedData);
            List<PersonContactedDataOfflineModelEntity> vehicleWithEntity =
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
            if (!dispositionDataResult) {
              return Result.apiFailure("Disposition Data Storage Failure");
            }
            final personContactedDataResult = _pTPMOMMasterDataDBSource
                .storePersonContactData(personContactDbModel);
            if (!personContactedDataResult) {
              return Result.apiFailure("PersonContacted Data Storage Failure");
            }
            final vehicleWithDataResult = _pTPMOMMasterDataDBSource
                .storeVehicleWithData(VehicleWithDbModel);
            if (!vehicleWithDataResult) {
              return Result.apiFailure("VehicleWith Data Storage Failure");
            }
            return Result.success(PTPMOMMasterDataOfflineEntity(
                dispositionEntity, personContactedEntity, vehicleWithEntity));
          case APIStatus.failure:
            return Result.failure(response.errorResponse);
        }
      } else {
        List<DispositionDataOfflineModelEntity> dispositionEntity =
            _pTPMOMMasterDataDBSource
                .getDispositionData()
                .map((e) => DispositionDataOfflineModelEntity(
                    e.name,
                    e.subDispositionData
                        .map((e) => SubDispositionDataOfflineModelEntity(
                            e.name, e.contactMode))
                        .toList()))
                .toList();

        List<PersonContactedDataOfflineModelEntity> personContactedEntity =
            _pTPMOMMasterDataDBSource
                .getPersonContactData()
                .map((e) => PersonContactedDataOfflineModelEntity(e.name))
                .toList();
        List<PersonContactedDataOfflineModelEntity> vehicleWithEntity =
            _pTPMOMMasterDataDBSource
                .getVehicleWithData()
                .map((e) => PersonContactedDataOfflineModelEntity(e.name))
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
