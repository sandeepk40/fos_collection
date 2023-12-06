import "package:dio/dio.dart";
import "package:fos_collection/features/account_details/data/model/payment_history_response_model.dart";
import "../../model/account_details_response_model.dart";
import "package:retrofit/retrofit.dart";
part "account_details_api.g.dart";

@RestApi()
abstract class AccountDetailsApi {
  factory AccountDetailsApi(Dio dio) = _AccountDetailsApi;

  @GET("collections/v1/account/accountdetails")
  Future<AccountDetailsResponseModel> fetchAccountDetails({
    @Query("hpaNo") String? hpaNumber,
  });

  @GET("collections/v1/payment/paymenthistory")
  Future<PaymentHistoryResponseModel> fetchPaymentHistory({
    @Query("hpaNo") String? hpaNumber,
  });

}
