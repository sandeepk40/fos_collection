import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/consumed_limit_response_model.dart";
import "../../model/cutsomer_traceable_response_model.dart";
import "../../model/linked_loan_account_details_response_model.dart";
import "../../model/media_upload_response_model.dart";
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

  @GET("account/checkLinkedLoan")
  Future<LinkedLoanAccountDetailsResponseModel> checkLinkedLoan({
    @Query("clusterId") required String? clusterId,
    @Query("userIds") required String? userIds,
  });

  @GET("disposition/supervisorvisit")
  Future<SuperVisorVisitResponseModel> getSuperVisorVisitDetails({
    @Query("hpaNo") required String? hpaNumber,
    @Query("srVisitReqStat") String? srVisitReqStat,
    @Query("srVisitStatusDspDate") String? srVisitStatusDspDate,
    @Query("srVisitStatusExpDate") String? srVisitStatusExpDate,
  });

  @GET("disposition/getdispositionexclusions")
  Future<CustomerTraceableResponseModel> getCustomerTraceableDetails({
    @Query("hpaNo") required String? hpaNumber,
    @Query("dispositionType") required String? dispositionType,
    @Query("contactMode") required String? contactMode,
  });

  @POST("document/uploadfiletos3")
  Future<HttpResponse<MediaUploadResponseModel>> uploadMediaFilesToS3({
    @Body() required Map<String, dynamic> requestValues,
  });

  @GET("account/consumedlimit")
  Future<ConsumedLimitResponseModel> getConsumedLimit({
    @Query("clusterId") required String clusterId,
    @Query("receiptDate") required String receiptDate,
    @Query("amount") String? amount,
  });
}
