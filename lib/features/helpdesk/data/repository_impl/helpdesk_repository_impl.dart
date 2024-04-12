import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/repositories/helpdesk_repository.dart";
import "../datasource/helpdesk_create_ticket_api.dart";
import "../model/helpdesk_create_ticket_request_model.dart";
import "package:network/repository/models/result.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../../../network/network_service.dart";
import "../../../../core/constants/app_strings.dart";

class HelpdeskRepositoryImpl extends HelpdeskRepository {
  final NetworkConnectivityInfo networkInfo;
  late HelpdeskCreateTicketApi _helpdeskCreateTicketApi;

  HelpdeskRepositoryImpl({
    required this.networkInfo,
    HelpdeskCreateTicketApi? helpdeskCreateTicketApi,
  }) {
    _helpdeskCreateTicketApi = helpdeskCreateTicketApi ??
        HelpdeskCreateTicketApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<HelpdeskCreateTicketResponseModel>> createTicket(
      HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      HelpdeskCreateTicketResponseModel response =
          await _helpdeskCreateTicketApi
              .createTicket(helpdeskCreateTicketRequestModel);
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
