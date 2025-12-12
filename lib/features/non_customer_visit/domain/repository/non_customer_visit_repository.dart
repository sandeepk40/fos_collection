import "dart:ffi";

import "package:network/repository/models/result.dart" show Result;

import "../../data/model/non_customer_visit_response_model.dart";
import "../../domain/entities/non_customer_visit_entity.dart";

abstract class NonCustomerVisitRepository {
  Future<Result<bool>> getNonCustomerVisit({
    required String visitType,
    required String visitLocationName,
    required String address,
    required String loanAccountNumber,
    required double latitude,
    required double longitude,
    required DateTime visitDate,
  });

  List<String> searchBranches(String searchText);
}
