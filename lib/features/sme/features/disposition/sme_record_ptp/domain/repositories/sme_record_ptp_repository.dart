import "package:network/repository/models/result.dart";

import "../../../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";

abstract class SMEPTPMOMMasterDataRepository {
  Future<Result<PTPMOMMasterDataOfflineEntity>> fetchSMEPtpMomMasterData();
}
