import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_person_contact_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_proof_of_visit_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_vehicle_with_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";

class PTPMOMMasterDataEntityMapper {
  static int id = 0;
  static List<PTPMOMDispositionDataDB> mapToDispositionDbModel(
      List<DispositionDataOfflineModelEntity>? dispositionModel) {
    return dispositionModel!
        .map((e) => PTPMOMDispositionDataDB('${id++}', e.name, e.actionCode,
            subDispositionData: e.subDispositionDataEntity
                .map((e) => PTPMOMSubDispositionDataDB(
                    '${id++}', e.name, e.actionCode, e.contactMode))
                .toList()))
        .toList();
  }

  static List<PersonContactDataDB> mapToPersonContactDbModel(
      List<PTPMOMCommonDataOfflineModelEntity>? personContactModel) {
    id = 0;
    return personContactModel!
        .map((e) => PersonContactDataDB('${id++}', e.name))
        .toList();
  }

  static List<vehicleWithDataDB> mapToVehicleWithDbModel(
      List<PTPMOMCommonDataOfflineModelEntity>? vehicleWithModel) {
    id = 0;
    return vehicleWithModel!
        .map((e) => vehicleWithDataDB('${id++}', e.name))
        .toList();
  }

  static List<ProofOfVisitDataDB> mapToProofOfVisitDbModel(
      List<PTPMOMCommonDataOfflineModelEntity>? proofOfVisitModel) {
    id = 0;
    return proofOfVisitModel!
        .map((e) => ProofOfVisitDataDB('${id++}', e.name))
        .toList();
  }

  static List<DispositionDataOfflineModelEntity> mapToDispositionEntity(
      List<DispositionDataOfflineModelResp>? dispositionModel) {
    return dispositionModel!
        .map((e) => DispositionDataOfflineModelEntity(
            e.name!,
            e.actionCode!,
            e.subDispositionData!
                .map((e) => SubDispositionDataOfflineModelEntity(
                    e.name!, e.actionCode!, e.contactMode!))
                .toList()))
        .toList();
  }

  static List<PTPMOMCommonDataOfflineModelEntity> mapToPersonContactEntity(
      List<PTPMOMCommonDataOfflineModelResp>? personContactModel) {
    return personContactModel!
        .map((e) => PTPMOMCommonDataOfflineModelEntity(e.name!))
        .toList();
  }

  static List<PTPMOMCommonDataOfflineModelEntity> mapToVehicleWithEntity(
      List<PTPMOMCommonDataOfflineModelResp>? vehicleWithModel) {
    return vehicleWithModel!
        .map((e) => PTPMOMCommonDataOfflineModelEntity(e.name!))
        .toList();
  }

  static List<PTPMOMCommonDataOfflineModelEntity> mapToProofOfVisitEntity(
      List<PTPMOMCommonDataOfflineModelResp>? proofOfVisitModel) {
    return proofOfVisitModel!
        .map((e) => PTPMOMCommonDataOfflineModelEntity(e.name!))
        .toList();
  }
}
