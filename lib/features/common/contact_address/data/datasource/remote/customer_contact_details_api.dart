import "package:retrofit/http.dart";
import "package:dio/dio.dart";

import "../../model/customer_contact_details_res_model.dart";

part "customer_contact_details_api.g.dart";

@RestApi()
abstract class CustomerContactDetailsApi {
  factory CustomerContactDetailsApi(Dio dio) = _CustomerContactDetailsApi;

  @POST("saveaddressandphone")
  Future<CustomerContactDetailsResponseModel> getCustomerContactDetails(
      {@Query("hpaNo") String? hpaNumber});
}
