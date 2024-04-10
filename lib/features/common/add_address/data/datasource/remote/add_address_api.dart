import "package:retrofit/http.dart";
import "package:dio/dio.dart";

import "../../model/add_address_response_model.dart";

part "add_address_api.g.dart";

@RestApi()
abstract class AddAddressApi {
  factory AddAddressApi(Dio dio) = _AddAddressApi;

  @GET("disposition/dispositionhistory")
  Future<AddAddressResponseModel> addAddressForHpa(
    @Query("hpaNo") String? hpaNumber,
  );
}
