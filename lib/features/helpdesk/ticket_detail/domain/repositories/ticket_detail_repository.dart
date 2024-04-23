import "package:network/repository/models/result.dart";
import "../../data/model/ticket_detail_response_model.dart";
import "../../data/model/ticket_detail_update_request_model.dart";
import "../../data/model/ticket_detail_update_response.dart";

abstract class TicketDetailRepository {
  Future<Result<TicketDetailResponseModel>> fetchTicketDetail(
      {required String ticketId});

  Future<Result<TicketDetailUpdateResponseModel>> updateTicketDetailData(
      {required String ticketId,
      required TicketDetailUpdateRequestModel ticketDetailUpdateRequestModel});
}
