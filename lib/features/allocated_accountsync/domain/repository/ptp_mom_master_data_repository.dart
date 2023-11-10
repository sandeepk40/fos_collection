import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:network/repository/models/result.dart";

abstract class PTPMOMMasterDataRepository {
  Future<Result<PTPMOMMasterDataOfflineEntity>> fetchPtpMomMasterData();
}
