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
  final TicketDetailApi _ticketDetailApi;

  TicketDetailRepositoryImpl({
    required this.networkInfo,
    TicketDetailApi? ticketDetailApi,
  }) : _ticketDetailApi =
            ticketDetailApi ?? TicketDetailApi(CollectionNetworkClient().dio) {}

  @override
  Future<Result<TicketDetailResponseModel>> fetchTicketDetail(
      {required String ticketId}) async {
    try {
      TicketDetailResponseModel response =
          await _ticketDetailApi.getTicketDetail(ticketId: ticketId);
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
      {required String? ticketId,
      required TicketDetailUpdateRequestModel
          ticketDetailUpdateRequestModel}) async {
    try {
      TicketDetailUpdateResponseModel response =
          await _ticketDetailApi.updateTicketDetail(
              ticketId: ticketId,
              ticketDetailUpdateRequestModel: ticketDetailUpdateRequestModel);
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
