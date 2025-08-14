import "package:dio/dio.dart";
import "package:network/endpoints/leads/models/address_verification_resp.dart";
import "package:network/endpoints/leads/models/cpv_req.dart";
import "package:retrofit/http.dart";

import "../model/application_list_resp.dart";
import "../model/assigned_task_cpv_resp.dart";

part "applications_api.g.dart";

@RestApi()
abstract class ApplicationsApi {
  factory ApplicationsApi(Dio dio) = _ApplicationsApi;

  @GET("lead/api/v1/leads/assignedCpvTasks")
  Future<ApplicationsListResp> fetchApplicationLists({
    @Query("pgNo") int? pageNo,
  });

  @GET("customer/api/assigned-cpv/{applicationId}")
  Future<AssignedTaskCPVResp> getAssignedCpv(
      {@Path("applicationId") required String applicationId});

  @POST("fos/api/v1/customer/{customerId}/cpv")
  Future<AddressVerificationResp> verifyCustomerAddress(
      {@Path("customerId") required String customerId,
      @Body() required CpvReqModel customerDetailsMap});
}
