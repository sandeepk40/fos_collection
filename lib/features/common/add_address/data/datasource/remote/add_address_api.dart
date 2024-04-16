import "package:retrofit/http.dart";
import "package:dio/dio.dart";

import "../../model/add_address_req_model.dart";
import "../../model/add_address_response_model.dart";

part "add_address_api.g.dart";

@RestApi()
abstract class AddAddressApi {
  factory AddAddressApi(Dio dio) = _AddAddressApi;

  @POST("saveaddressandphone")
  Future<AddAddressResponseModel> addAddressForHpa(
      {@Body() required AddAddressRequestModel addAddressRequestModel});
}
