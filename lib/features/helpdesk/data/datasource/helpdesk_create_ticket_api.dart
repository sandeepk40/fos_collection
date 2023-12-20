import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

part "helpdesk_create_ticket_api.g.dart";

@RestApi()
abstract class HelpdeskCreateTicketApi {
  factory HelpdeskCreateTicketApi(Dio dio) = _HelpdeskCreateTicketApi;

  @POST("collections/v1/helpdesk")
  Future<HelpDeskCreateTicketResponseModel> createTicket({
    @Body()
  });
}