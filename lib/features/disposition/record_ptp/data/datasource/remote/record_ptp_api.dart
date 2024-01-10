import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/record_ptp_idempotent_res_model.dart";
import "../../model/record_ptp_response_model.dart";

import "../../model/supervisor_visit_response_model.dart";
part "record_ptp_api.g.dart";

@RestApi()
abstract class RecordPtpApi {
  factory RecordPtpApi(Dio dio) = _RecordPtpApi;

  @POST("disposition/record-disposition")
  Future<HttpResponse<RecordPtpResponseModel>> recordPtp({
    @Header("idempotencyId") required int idempotencyId,
    @Body() required Map<String, dynamic> requestValues,
  });

  @POST("Idempotent/create")
  Future<HttpResponse<RecordPtpIdempotentIdResponseModel>>
      createRecordPtpUniqueIdempotentId({
    @Query("requestType") required String? requestType,
  });

  @GET("disposition/supervisorvisit")
  Future<SuperVisorVisitResponseModel> getSuperVisorVisitDetails({
    @Query("hpaNo") required String? hpaNumber,
  });
}
