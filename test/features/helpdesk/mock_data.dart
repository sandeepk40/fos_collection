import "package:fos_collection/features/helpdesk/data/datasource/helpdesk_create_ticket_api.dart";
import "package:fos_collection/features/helpdesk/data/datasource/helpdesk_create_ticket_api.g.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_create_ticket_response_model.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_create_ticket_response_model.g.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_create_ticket_request_model.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_create_ticket_request_model.g.dart";

final helpdeskCreateTicketResponse = = json.decode('''{"status":"success","data":{"service_request":{"id": 309}}}''');

class MockHelpdeskCreateTicketSuccessApi extends Mock implements HelpdeskCreateTicketApi {
  @override
  Future<HelpdeskCreateTicketResponseModel> createTicket({
    HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel
  }) async {
    final value = HelpdeskCreateTicketResponseModel.fromJson(helpdeskCreateTicketResponse);
    return Future.value(value);
  }
}
