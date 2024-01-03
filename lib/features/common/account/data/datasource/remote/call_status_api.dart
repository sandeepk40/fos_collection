import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/call_status_resp_model.dart";
part "call_status_api.g.dart";

@RestApi()
abstract class CallStatusApi {
  factory CallStatusApi(Dio dio) = _CallStatusApi;
  @GET("knowlarity/knowlarity-info")
  Future<CallStatusResponseModel> getCallStatus({
      @Query("callerId") String? callerId});
}
