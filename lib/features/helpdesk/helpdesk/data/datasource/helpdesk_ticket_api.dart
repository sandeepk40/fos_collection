import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../model/helpdesk_get_ticket_response_model.dart";

part "helpdesk_ticket_api.g.dart";

@RestApi()
abstract class HelpdeskTicketApi {
  factory HelpdeskTicketApi(Dio dio) = _HelpdeskTicketApi;

  @GET("helpdesk/ticket")
  Future<HelpdeskGetTicketResponseModel> getTicket(
      {@Query("email") required String email});
}
