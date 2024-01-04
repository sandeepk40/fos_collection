import "package:network/repository/models/result.dart";

import "../entities/record_ptp_entity.dart";
import "../entities/record_ptp_hpa_search_entity.dart";
import "../../data/model/record_ptp_response_model.dart";

abstract class RecordPtpRepository {
  Future<Result<RecordPtpResponseModel>> recordPtpMom(
      {RecordPtpEntity? recordPtpEntity});

  Future<Result<void>> offlineRestriction();

  Future<bool> checkOnline();
}
