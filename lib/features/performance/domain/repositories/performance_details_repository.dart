import "package:network/repository/models/result.dart";

import "../../data/model/performance_details_response_model.dart";


abstract class PerformanceDetailsRepository {
  Future<Result<PerformanceDetailsResponseModel>> getReporteesPerformanceDetails();
}
