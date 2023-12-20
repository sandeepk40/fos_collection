import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/helpdesk/domain/repositories/helpdesk_repository.dart";
import "package:fos_collection/features/helpdesk/data/datasource/helpdesk_create_ticket_api.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_create_ticket_request_model.dart";

class HelpdeskRepositoryImpl extends HelpdeskRepository {
  final NetworkConnectivityInfo networkInfo;
  late HelpdeskCreateTicketApi _helpdeskCreateTicketApi;

  HelpdeskRepositoryImpl({
    required this.networkInfo,
    HelpdeskCreateTicketApi? helpdeskCreateTicketApi,
  }) {
    _helpdeskCreateTicketApi = HelpdeskCreateTicketApi ?? HelpdeskCreateTicketApi(DioHelper.getDioClient());
  }

  @override
  Future<Result<HelpDeskCreateTicketResponseModel>> createTicket(
      HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel) async{
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }

    try {
      int? idempotentId;
      HelpDeskCreateTicketResponseModel response =
      await _helpdeskCreateTicketApi.createTicket(helpdeskCreateTicketRequestModel);

    } catch (e) {
      return Result.apiFailure(e);
    }

  }
}
