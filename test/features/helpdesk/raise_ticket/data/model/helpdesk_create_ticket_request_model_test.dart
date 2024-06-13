import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/model/helpdesk_create_ticket_request_model.dart";

void main (){
  late Map<String,dynamic> json;

  setUp(() {
    json = {
      "email" : "",
      "brief_description" : "",
      "application_name" : "",
      "sub_category_1" : "",
      "sub_category_2" : "",
      "s3Attachments" : [],
    };
  });

  test("object has correct properties", () {
    final requestModel = HelpdeskCreateTicketRequestModel.fromJson(json);
    expect(requestModel.email, "");
    expect(requestModel.briefDescription, "");
    expect(requestModel.applicationName, "");
    expect(requestModel.subCategory1, "");
    expect(requestModel.subCategory2, "");
    expect(requestModel.uploadTicketAttachmentsList, []);
  });
}