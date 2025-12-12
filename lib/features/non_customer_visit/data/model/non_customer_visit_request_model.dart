import "dart:ffi";

import "../../non_customer_visit_constants.dart";

final class NonCustomerVisitRequestModel {
  NonCustomerVisitRequestModel();

  static Map<String, dynamic> toJson({
    required String visitType,
    required String visitLocationName,
    required String address,
    required String loanAccountNumber,
    required double latitude,
    required double longitude,
    required String visitDate,
  }) {
    Map<String, dynamic> requestData = {};
    requestData[NonCustomerVisitConstants.kVisitType] = visitType;
    requestData[NonCustomerVisitConstants.kVisitLocationName] =
        visitLocationName;
    requestData[NonCustomerVisitConstants.kAddress] = address;
    requestData[NonCustomerVisitConstants.kLoanAccountNumber] =
        loanAccountNumber;
    requestData[NonCustomerVisitConstants.kLatitude] = latitude;
    requestData[NonCustomerVisitConstants.kLongitude] = longitude;
    requestData[NonCustomerVisitConstants.kVisitDate] = visitDate;
    return requestData;
  }
}
