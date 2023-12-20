import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/helpdesk/domain/repositories/helpdesk_repository.dart";

class HelpdeskRepositoryImpl extends HelpdeskRepository {
  final NetworkConnectivityInfo networkInfo;
  late HelpdeskCreateTicketApi _helpdeskCreateTicketApi;

  HelpdeskRepositoryImpl({
    required this.networkInfo,
    HelpdeskCreateTicketApi? helpdeskCreateTicketApi,
  }) {
    _helpdeskCreateTicketApi = HelpdeskCreateTicketApi ?? HelpdeskCreateTicketApi(DioHelper.getDioClient());
  }

  @override
  Future<Result<HelpDeskCreateTicketResponseModel>> createTicket(
      HelpdeskCreateTicketRequestModel helpdeskCreateTicketRequestModel) async{
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }

    try {
      int? idempotentId;
      RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
      await _recordPtpApi.createRecordPtpUniqueIdempotentId(
          requestType: "disposition");
      switch (checkResponseStatus(
          idempotentIdResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          idempotentId = idempotentIdResponseModel.data?.idempotenetId ?? 0;
          break;
        case APIStatus.failure:
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }

      CollectPaymentResponseModel response = await _paymentApi.submitPayment(
          idempotencyId: idempotentId,
          requestValues:
          CollectPaymentRequestMapper.toJson(collectionPaymentEntity));
      switch (checkResponseStatus(response.status.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          List<String> messages = [];
          messages.add(response.data?.message ?? "");
          ErrorResponse errorResponse = ErrorResponse("", messages);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }

  }
}
