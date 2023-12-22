import "package:network/repository/models/result.dart";
import "../../data/model/soa_res_model.dart";
import "../entities/soa_entity.dart";

abstract class SOARepository {
  Future<Result<SOAEntity>> fetchSOADetails(
      String? contractNo, String? userId, String? soaDate);
}
