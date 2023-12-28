import "package:network/repository/models/result.dart";

import "../entities/ptp_mom_config_collections_data_entity.dart";
import "../entities/ptp_mom_master_data_offline_entity.dart";

abstract class PTPMOMMasterDataRepository {
  Future<Result<PTPMOMMasterDataOfflineEntity>> fetchPtpMomMasterData();
  Future<Result<PTPMOMConfigCollectionsDataEntity>>
      fetchPtpMomConfigurationsData();
  Future<Result<String>> getReceiptNumbers({String? accountType});
  Future<bool> updateReceiptNumbersAssigned({required String receiptNumber});
}
