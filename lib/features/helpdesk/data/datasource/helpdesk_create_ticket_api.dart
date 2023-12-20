import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "package:network/repository/models/result.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../data/model/helpdesk_create_ticket_request_model.dart";

part "helpdesk_create_ticket_api.g.dart";

@RestApi()
abstract class HelpdeskCreateTicketApi {
  factory HelpdeskCreateTicketApi(Dio dio) = _HelpdeskCreateTicketApi;

  @POST("collections/v1/helpdesk/ticket/create")
  Future<HelpdeskCreateTicketResponseModel> createTicket(
    @Body()  HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel
  );
}