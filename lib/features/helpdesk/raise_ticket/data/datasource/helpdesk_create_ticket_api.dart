import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../data/model/helpdesk_create_ticket_request_model.dart";

part "helpdesk_create_ticket_api.g.dart";

@RestApi()
abstract class RaiseTicketHelpdeskCreateTicketApi {
  factory RaiseTicketHelpdeskCreateTicketApi(Dio dio) =
      _RaiseTicketHelpdeskCreateTicketApi;

  @POST("helpdesk/ticket/create")
  Future<HelpdeskCreateTicketResponseModel> createTicket(
      @Body()
          HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel);
}
