import "package:network/endpoints/leads/models/address_verification_resp.dart";
import "package:network/endpoints/leads/models/cpv_req.dart";
import "package:network/repository/models/result.dart";

import "../model/application_list_resp.dart";
import "../model/assigned_task_cpv_resp.dart";

abstract class AssignedTaskRepository {
  Future<Result<ApplicationsListResp>> fetchApplicationsLists({int? pageNo});

  Future<Result<List<AssignedTaskCPVDetails>?>>
      fetchAssignedTaskForSelectedLead(String applicationId);

  Future<Result<AddressVerificationResp>> verifyAssignedTaskCustomerAddress(
      {required String customerId, required CpvReqModel data});
}
