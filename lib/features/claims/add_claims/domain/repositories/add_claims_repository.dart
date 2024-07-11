import "package:network/repository/models/result.dart";

import "../../data/model/submit_claims_request_model.dart";
import "../../data/model/submit_claims_response_model.dart";

abstract class AddClaimsRepository {
  Future<Result<SubmitClaimsResponseModel>> addUserClaimsData(
      {required SubmitClaimsRequest submitClaimsRequestModel});
}
