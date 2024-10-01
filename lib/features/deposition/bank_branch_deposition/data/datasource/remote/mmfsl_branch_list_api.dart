import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/mmfsl_branch_response_model.dart";

part "mmfsl_branch_list_api.g.dart";

@RestApi()
abstract class MmfslBranchListApi {
  factory MmfslBranchListApi(Dio dio) = _MmfslBranchListApi;

  @GET("universal-master-service/v1/branches")
  Future<MMFSLBranchResponseModel> getMMFSLBranches();
}
