import "package:network/endpoints/common/error_response.dart";
import "package:network/endpoints/leads/models/address_verification_resp.dart";
import "package:network/endpoints/leads/models/cpv_req.dart";
import "package:network/repository/models/result.dart";
import "../datasource/applications_api.dart";
import "../model/application_list_resp.dart";
import "../model/assigned_task_cpv_resp.dart";
import "assigned_task_repository.dart";

class AssignedTaskRepositoryImpl implements AssignedTaskRepository {
  final ApplicationsApi _leadsApi;
  AssignedTaskRepositoryImpl(this._leadsApi);

  @override
  Future<Result<ApplicationsListResp>> fetchApplicationsLists(
      {int? pageNo}) async {
    try {
      final ApplicationsListResp response =
          await _leadsApi.fetchApplicationLists(pageNo: pageNo);
      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.failure(ErrorResponse(e.toString(), []));
    }
  }

  @override
  Future<Result<List<AssignedTaskCPVDetails>?>>
      fetchAssignedTaskForSelectedLead(String applicationId) async {
    try {
      final AssignedTaskCPVResp response =
          await _leadsApi.getAssignedCpv(applicationId: applicationId);
      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<AssignedTaskCPVDetails>? assignedList = response.cpvList
              ?.map((assignedCpv) => AssignedTaskCPVDetails(
                    customerId: assignedCpv.customerId,
                    firstName: assignedCpv.firstName,
                    middleName: assignedCpv.middleName,
                    lastName: assignedCpv.lastName ?? "",
                    mobileNumber: assignedCpv.mobileNumber ?? "",
                    customerType: assignedCpv.customerType,
                    addresses: assignedCpv.addresses ?? [],
                  ))
              .toList();
          return Result.success(assignedList);
        case APIStatus.failure:
          return Result.success([]);
      }
    } catch (e) {
      return Result.success([]);
    }
  }

  @override
  Future<Result<AddressVerificationResp>> verifyAssignedTaskCustomerAddress(
      {required String customerId, required CpvReqModel data}) async {
    try {
      var response = await _leadsApi.verifyCustomerAddress(
          customerId: customerId, customerDetailsMap: data);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
