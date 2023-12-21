import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/soa_res_model.dart";
part "soa_api.g.dart";

@RestApi()
abstract class SOADataApi {
  factory SOADataApi(Dio dio) = _SOADataApi;

  @GET("collections/v1/account/soaaccountdetails")
  Future<SOAResponseModel> fetchSOADetails({
    @Query("ContractNo") String? accountNo,
    @Query("EmpCode") String? userID,
    @Query("Date") String? soaDate,
  });
}
