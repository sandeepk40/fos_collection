import 'package:dio/dio.dart';
import 'package:fos_collection/features/account_details/data/model/account_details_response_model.dart';
import 'package:retrofit/retrofit.dart';
part 'account_details_api.g.dart';
@RestApi()
abstract class AccountDetailsApi {
  factory AccountDetailsApi(Dio dio) = _AccountDetailsApi;

  @GET("collections/v1/account/allocatedetails")
  Future<AccountDetailsResponseModel> fetchAccountDetails({
    @Query('hpaNumber') String? hpaNumber,
  });
}
