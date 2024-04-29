import "package:network/repository/models/result.dart";
import "../../data/model/helpdesk_get_ticket_response_model.dart";

abstract class HelpdeskRepository {
  Future<Result<HelpdeskGetTicketResponseModel>> getTicket(
      {required String email});
}
