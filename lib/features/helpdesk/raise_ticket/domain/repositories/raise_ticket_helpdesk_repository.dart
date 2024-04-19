import "package:network/repository/models/result.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../data/model/helpdesk_create_ticket_request_model.dart";

abstract class RaiseTicketHelpdeskRepository {
  Future<Result<HelpdeskCreateTicketResponseModel>> createTicket(
      HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel);
}
