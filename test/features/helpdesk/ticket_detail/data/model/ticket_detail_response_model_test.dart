import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/data/model/ticket_detail_response_model.dart";

void main() {
  late Map<String, dynamic> json;

  setUp(() {
    json = {
      "data": {
        "ticketId": "",
        "issueSubType": "",
        "issueType": "",
        "createdOn": "",
        "attachments": [],
        "status": ""
      }
    };
  });

  // test("object has correct properties", () {
  //   final requestModel = TicketDetailResponseModel.fromJson(json);
  //   expect(requestModel.data?.ticketId, "");
  //   expect(requestModel.data?.issueSubType, "");
  //   expect(requestModel.data?.issueType, "");
  //   expect(requestModel.data?.createdOn, "");
  //   expect(requestModel.data?.attachments, []);
  //   expect(requestModel.data?.status, "");
  // });
}
