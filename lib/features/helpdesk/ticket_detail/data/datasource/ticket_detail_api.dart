import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../model/ticket_detail_response_model.dart";
import "../model/ticket_detail_update_request_model.dart";
import "../model/ticket_detail_update_response.dart";

part "ticket_detail_api.g.dart";

@RestApi()
abstract class TicketDetailApi {
  factory TicketDetailApi(Dio dio) = _TicketDetailApi;

  @GET("helpdesk/ticket/{id}")
  Future<TicketDetailResponseModel> getTicketDetail(
      {@Path("id") required String? ticketId});

  @PUT("helpdesk/ticket")
  Future<TicketDetailUpdateResponseModel> updateTicketDetail(
      {@Query("id")
          required String? ticketId,
      @Body()
          required TicketDetailUpdateRequestModel
              ticketDetailUpdateRequestModel});
}
