import "package:dio/dio.dart";
import "package:fos_collection/features/ptp_mom/data/model/hpa_number_search_response_model.dart";
import "package:fos_collection/features/ptp_mom/data/model/record_ptp_mom_req_model.dart";
import "package:retrofit/retrofit.dart";

import "../../model/record_ptp_mom_response_model.dart";
part 'record_ptp_mom_api.g.dart';

@RestApi()
abstract class RecordPtpMomApi {

  factory RecordPtpMomApi(Dio dio) = _RecordPtpMomApi;

  @POST("bff/disposition/record-disposition")
  Future<RecordPtpMomResponseModel> recordPtpMom({
    @Body() required RecordPtpMomRequestModel? recordPtpMomRequestModel,
  });

}