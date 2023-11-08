import "package:flutter/foundation.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/ptp_mom_master_data_manager.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "package:network/repository/models/result.dart";

class PTPMOMMasterDataManagerImpl implements PTPMOMMasterDataManager {
  late PTPMOMMasterDataRepository ptpMomMasterDataRepository;

  PTPMOMMasterDataManagerImpl({required this.ptpMomMasterDataRepository});

  @override
  Future<void> startPTPMasterDataSync() async {
    final Result<dynamic> result =
        await ptpMomMasterDataRepository.fetchPtpMomMasterData();

    if (result is Success<PTPMOMMasterDataOfflineEntity>) {
      if (kDebugMode) {
        print('PTP MOM Success');
      }
    } else {
      if (kDebugMode) {
        print('PTP MOM Failure');
      }
    }
  }
}
