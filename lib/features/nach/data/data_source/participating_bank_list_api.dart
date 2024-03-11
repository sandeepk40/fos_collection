import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../model/participating_bank_list_response_model.dart";

part "participating_bank_list_api.g.dart";

@RestApi()
abstract class ParticipatingBankListApi {
  factory ParticipatingBankListApi(Dio dio) = _ParticipatingBankListApi;

  @GET("master/api/v1/bank/getParticipatingBankList")
  Future<ParticipatingBankListResponseModel> getParticipatingBankList();
}
