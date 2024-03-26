import "package:network/repository/models/result.dart";
import "../entities/soa_entity.dart";

abstract class SOARepository {
  Future<Result<SOAEntity>> fetchSOADetails(
      String? contractNo, String? userId, String? soaDate);
}
