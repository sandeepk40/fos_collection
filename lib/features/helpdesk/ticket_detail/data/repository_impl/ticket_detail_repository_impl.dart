import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/repositories/ticket_detail_repository.dart";
import "package:network/repository/models/result.dart";
import "../../../../../network/network_service.dart";
import "../datasource/ticket_detail_api.dart";
import "../model/ticket_detail_response_model.dart";
import "../model/ticket_detail_update_request_model.dart";
import "../model/ticket_detail_update_response.dart";

class TicketDetailRepositoryImpl extends TicketDetailRepository {
  final NetworkConnectivityInfo networkInfo;
  late TicketDetailApi _helpdeskTicketApi;

  TicketDetailRepositoryImpl({
    required this.networkInfo,
    TicketDetailApi? helpdeskTicketApi,
  }) {
    _helpdeskTicketApi =
        helpdeskTicketApi ?? TicketDetailApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<TicketDetailResponseModel>> fetchTicketDetail(
      String ticketId) async {
    try {
      TicketDetailResponseModel response =
          await _helpdeskTicketApi.getTicketDetail(ticketId);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          ErrorResponse errorResponse = ErrorResponse(
              response.errorCode ?? "", response.errorResponse?.messages ?? []);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<TicketDetailUpdateResponseModel>> updateTicketDetailData(
      String? ticketId,
      TicketDetailUpdateRequestModel ticketDetailUpdateRequestModel) async {
    try {
      TicketDetailUpdateResponseModel response = await _helpdeskTicketApi
          .updateTicketDetail(ticketId, ticketDetailUpdateRequestModel);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          ErrorResponse errorResponse = ErrorResponse(
              response.errorCode ?? "", response.errorResponse?.messages ?? []);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
