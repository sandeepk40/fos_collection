import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../data/model/helpdesk_create_ticket_request_model.dart";

part "raise_helpdesk_ticket_api.g.dart";

@RestApi()
abstract class RaiseHelpdeskTicketApi {
  factory RaiseHelpdeskTicketApi(Dio dio) =
      _RaiseHelpdeskTicketApi;

  @POST("helpdesk/ticket/create")
  Future<HelpdeskCreateTicketResponseModel> createTicket(
      @Body()
          HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel);
}
