import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/record_ptp_mom_IdempotentId_req_model.dart";
import "../../model/record_ptp_mom_req_model.dart";
import "../../model/record_ptp_mom_IdempotentId_res_model.dart";
import "../../model/record_ptp_mom_response_model.dart";
part "record_ptp_mom_api.g.dart";

@RestApi()
abstract class RecordPtpMomApi {

  factory RecordPtpMomApi(Dio dio) = _RecordPtpMomApi;

  @POST("collections/v1/bff/disposition/record-disposition")
  Future<RecordPtpMomResponseModel> recordPtpMom({
    @Header("idempotencyId") required String idempotencyId,
    @Body() required RecordPtpMomRequestModel? recordPtpMomRequestModel,
  });

  @POST("collections/v1/bff/Idempotent/create")
  Future<RecordPtpMomIdempotentIdResponseModel> createRecordPtpUniqueIdempotentId({
    @Body() required RecordPtpMomIdempotentIdRequestModel? requestModel,
  });
}