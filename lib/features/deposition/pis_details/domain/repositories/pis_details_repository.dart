import "package:network/repository/models/result.dart";
import "../../data/model/pis_details_request_model.dart";
import "../entities/pis_details_entity.dart";

abstract class PISDetailsRepository {
  Future<Result<PISDetailsEntity>> fetchPISDetails(
      {required PISDetailsRequestModel pisDetailsRequestModel});
}
