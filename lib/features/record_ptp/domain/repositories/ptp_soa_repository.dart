import "package:network/repository/models/result.dart";

import "../../data/model/ptp_soa_res_model.dart";

abstract class PtpSOARepository {
  Future<Result<PtpSOAResponseModel>> fetchSOADetails(
      String? contractNo, String? userId, String? soaDate);
}
