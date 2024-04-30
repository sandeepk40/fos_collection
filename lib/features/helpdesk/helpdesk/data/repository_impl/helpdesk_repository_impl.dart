import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/repositories/helpdesk_repository.dart";
import "../datasource/helpdesk_ticket_api.dart";
import "package:network/repository/models/result.dart";
import "../../../../../network/network_service.dart";
import "../model/helpdesk_get_ticket_response_model.dart";

class HelpdeskRepositoryImpl extends HelpdeskRepository {
  final NetworkConnectivityInfo networkInfo;
  late HelpdeskTicketApi _helpdeskTicketApi;

  HelpdeskRepositoryImpl({
    required this.networkInfo,
    HelpdeskTicketApi? helpdeskTicketApi,
  }) {
    _helpdeskTicketApi =
        helpdeskTicketApi ?? HelpdeskTicketApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<HelpdeskGetTicketResponseModel>> getTicket(
      {required String email}) async {
    try {
      HelpdeskGetTicketResponseModel response =
          await _helpdeskTicketApi.getTicket(email: email);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          ErrorResponse errorResponse = ErrorResponse(
              response.errorCode ?? "", response.errorResponse?.messages ?? []);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
