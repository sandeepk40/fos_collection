import "package:dio/dio.dart";
import "package:fos_collection/features/ptp_mom/data/model/hpa_number_search_response_model.dart";
import "package:retrofit/retrofit.dart";
part 'record_ptp_mom_api.g.dart';

@RestApi()
abstract class RecordPtpMomApi {

  factory RecordPtpMomApi(Dio dio) = _RecordPtpMomApi;

  @GET("collections/v1//account/accountdetailsforrecordptp")
  Future<HpaNumberSearchResponseModel> searchAccountDetailsUsingHpaNumber({
    @Query("hpaNo") String? hpaNumber,
  });
}