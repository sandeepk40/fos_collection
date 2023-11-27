import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/record_ptp_IdempotentId_req_model.dart";
import "../../model/record_ptp_req_model.dart";
import "../../model/record_ptp_IdempotentId_res_model.dart";
import "../../model/record_ptp_response_model.dart";
part "record_ptp_api.g.dart";

@RestApi()
abstract class RecordPtpApi {

  factory RecordPtpApi(Dio dio) = _RecordPtpApi;

  @POST("collections/v1/bff/disposition/record-disposition")
  Future<RecordPtpResponseModel> recordPtp({
    @Header("idempotencyId") required String idempotencyId,
    @Body() required RecordPtpRequestModel? recordPtpMomRequestModel,
  });

  @POST("collections/v1/bff/Idempotent/create")
  Future<RecordPtpIdempotentIdResponseModel> createRecordPtpUniqueIdempotentId({
    @Body() required RecordPtpIdempotentIdRequestModel? requestModel,
  });
}