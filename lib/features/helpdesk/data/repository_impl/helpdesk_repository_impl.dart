import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/helpdesk/domain/repositories/helpdesk_repository.dart";
import "package:fos_collection/features/helpdesk/data/datasource/helpdesk_create_ticket_api.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_create_ticket_request_model.dart";
import "../../domain/repositories/helpdesk_repository.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../data/model/helpdesk_create_ticket_request_model.dart";
import "../../../../network/network_service.dart";

class HelpdeskRepositoryImpl extends HelpdeskRepository {
  final NetworkConnectivityInfo networkInfo;
  late HelpdeskCreateTicketApi _helpdeskCreateTicketApi;

  HelpdeskRepositoryImpl({
    required this.networkInfo,
    HelpdeskCreateTicketApi? helpdeskCreateTicketApi,
  }) {
    _helpdeskCreateTicketApi = helpdeskCreateTicketApi ?? HelpdeskCreateTicketApi(CollectionNetworkClient().dio);
  }

  @override
  Future<HelpDeskCreateTicketResponseModel> createTicket(
      HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel) async{
    if (await networkInfo.isConnected() == false) {
     // return Result.failure(ErrorResponse("", [noInternetConnection]));
      return HelpDeskCreateTicketResponseModel(serviceRequest: ServiceRequest(id:0));
    }

    try {
      int? idempotentId;
      HelpDeskCreateTicketResponseModel response =
      await _helpdeskCreateTicketApi.createTicket(helpdeskCreateTicketRequestModel) ?? HelpDeskCreateTicketResponseModel(serviceRequest: ServiceRequest(id:0));

    } catch (e) {
      //return Result.apiFailure(e);
      return HelpDeskCreateTicketResponseModel(serviceRequest: ServiceRequest(id:0));
    }

  }
}
