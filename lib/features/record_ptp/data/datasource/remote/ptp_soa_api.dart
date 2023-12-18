import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/ptp_soa_res_model.dart";


part "ptp_soa_api.g.dart";

@RestApi()
abstract class PtpSOADataApi {
  factory PtpSOADataApi(Dio dio) = _PtpSOADataApi;

  @GET("services/v1/GetSOA")
  Future<PtpSOAResponseModel> fetchSOADetails(
      @Query("ContractNo") String? accountNo,
      @Query("EmpCode") String? userID,
      @Query("Date") String? soaDate,
      );
}

