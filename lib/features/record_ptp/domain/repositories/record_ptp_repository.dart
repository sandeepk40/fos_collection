import "package:network/repository/models/result.dart";

import "../entities/record_ptp_hpa_search_entity.dart";
import "../../data/model/record_ptp_req_model.dart";
import "../../data/model/record_ptp_response_model.dart";

abstract class RecordPtpRepository {
  Future<Result<RecordPtpHpaSearchEntity>> searchAccountDetailsHpaNumber(
      {String? hpaNumber});

  Future<Result<RecordPtpResponseModel>> recordPtpMom(
      {RecordPtpRequestModel? recordPtpMomRequestModel});

}
