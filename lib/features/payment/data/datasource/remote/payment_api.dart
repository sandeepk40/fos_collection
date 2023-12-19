import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

part "payment_api.g.dart";

@RestApi()
class PaymentApi{

  factory PaymentApi(Dio dio) = _PaymentApi;

}