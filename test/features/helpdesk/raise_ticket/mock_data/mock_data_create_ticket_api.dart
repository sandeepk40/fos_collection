import "dart:convert";
import "package:fos_collection/features/helpdesk/raise_ticket/data/datasource/raise_helpdesk_ticket_api.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/model/helpdesk_create_ticket_request_model.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/model/helpdesk_create_ticket_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:retrofit/retrofit.dart";

final helpdeskCreateTicketResponse = json
    .decode('''{"status":"success","data":{"service_request":{"id": 309}}}''');

class MockHelpdeskCreateTicketSuccessApi extends Mock
    implements RaiseHelpdeskTicketApi {
  @override
  Future<HelpdeskCreateTicketResponseModel> createTicket(
      @Body()
      HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel) async {
    final value = HelpdeskCreateTicketResponseModel.fromJson(
        helpdeskCreateTicketResponse);
    return Future.value(value);
  }
}
