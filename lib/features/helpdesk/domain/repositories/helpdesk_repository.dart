import "package:database/master/tables/bank_master.dart";
import "package:network/repository/models/result.dart";
import "../../domain/repositories/helpdesk_repository.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../data/model/helpdesk_create_ticket_request_model.dart";

abstract class HelpdeskRepository {
  Future<Result<HelpDeskCreateTicketResponseModel>> createTicket(
      HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel);
}
