import "package:network/repository/models/result.dart";
import "../../data/model/legal_history_request_model.dart";

abstract class LegalHistoryRepository {
  Future<Result<dynamic>> getLegalHistory(
      {LegalHistoryRequestModel? legalHistoryRequestModel});
}
