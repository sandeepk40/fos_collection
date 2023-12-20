import "package:network/repository/models/result.dart";
import "../../data/model/soa_res_model.dart";

abstract class SOARepository {
  Future<Result<SOAResponseModel>> fetchSOADetails(
      String? contractNo, String? userId, String? soaDate);
}
