import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/mmfsl_branch_response_model.dart";

part "mffsl_branch_list_api.g.dart";

@RestApi()
abstract class MffslBranchListApi {
  factory MffslBranchListApi(Dio dio) = _MffslBranchListApi;

  @GET("universal-master-service/v1/branches")
  Future<MMFSLBranchResponseModel> getMMFSLBranches();
}