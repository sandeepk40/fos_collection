import "dart:convert";

import "package:fos_collection/features/helpdesk/ticket_detail/data/datasource/ticket_detail_api.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/data/model/ticket_detail_response_model.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/data/model/ticket_detail_update_response.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/data/model/ticket_detail_update_request_model.dart";
import "package:mocktail/mocktail.dart";

final ticketDetailSucsessResponse = json.decode('''{
  "status": "success",
  "errorMessage":"",
  "data": {
    "ticket" : {  "intialComment": "Decrypted error response successful",
        "ticketId": 123,
        "issueSubType": "Technical error",
        "issueType": "Deep technical error",
        "createdOn": "23 May 2023",
        "initialComment":"initial comments",
        "finalComment":"final comment",
        "attachments": [
          {
            "attachmentURL":"",
            "contentType":"image",
            "createdAt":"23 May 2023",
            "name":"attachment.img"
          }
        ],
        "status": "OPEN"}
  },
  "errorResponse":null
}''');

final ticketDetailFailureResponse = json.decode('''{"status":"failure","data":{
    }}''');

final ticketDetailUpdateSucessResponse = json.decode('''{
  "status": "success",
  "errorCode":"",
  "data": {"message": ""},
  "errorResponse":null
}''');

final ticketDetailUpdateFailureResponse =
    json.decode('''{"status":"failure","data":"","errorResponse":null}''');

TicketDetailResponseModel ticketDetailSuccessRes =
    TicketDetailResponseModel.fromJson(ticketDetailSucsessResponse);

TicketDetailResponseModel ticketDetailFailureRes =
    TicketDetailResponseModel.fromJson(ticketDetailFailureResponse);

TicketDetailUpdateResponseModel ticketDetailUpdateSuccessRes =
    TicketDetailUpdateResponseModel.fromJson(ticketDetailUpdateSucessResponse);

TicketDetailUpdateResponseModel ticketDetailUpdateFailureRes =
    TicketDetailUpdateResponseModel.fromJson(ticketDetailFailureResponse);

class MockTicketDetailApi extends Mock implements TicketDetailApi {
  @override
  Future<TicketDetailResponseModel> getTicketDetail(
      {required int ticketId}) async {
    return Future.value(ticketDetailSuccessRes);
  }

  @override
  Future<TicketDetailUpdateResponseModel> updateTicketDetail(
      {required String? ticketId,
      required TicketDetailUpdateRequestModel ticketDetailUpdateRequestModel}) {
    return Future.value(ticketDetailUpdateSuccessRes);
  }
}

class MockTicketDetailApiFailure extends Mock implements TicketDetailApi {
  @override
  Future<TicketDetailResponseModel> getTicketDetail(
      {required int ticketId}) async {
    return Future.value(ticketDetailFailureRes);
  }

  @override
  Future<TicketDetailUpdateResponseModel> updateTicketDetail(
      {required String? ticketId,
      required TicketDetailUpdateRequestModel ticketDetailUpdateRequestModel}) {
    return Future.value(ticketDetailUpdateFailureRes);
  }
}
