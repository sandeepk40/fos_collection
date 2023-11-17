import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_enity.dart";
import "package:network/repository/models/result.dart";

import "../../data/model/record_ptp_mom_req_model.dart";
import "../../data/model/record_ptp_mom_response_model.dart";

abstract class RecordPtpMomRepository {
  Future<Result<HpaNumberEntity>> searchAccountDetailsHpaNumber(
      {String? hpaNumber});

  Future<Result<RecordPtpMomResponseModel>> recordPtpMom(
      {RecordPtpMomRequestModel? recordPtpMomRequestModel});

}
