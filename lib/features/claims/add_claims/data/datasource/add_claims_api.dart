import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
// import "package:network/repository/models/result.dart";

part "add_claims_api.g.dart";

@RestApi()
abstract class AddClaimsApi {
  factory AddClaimsApi(Dio dio) = _AddClaimsApi;
}
