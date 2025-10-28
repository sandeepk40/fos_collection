import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../model/sme_media_upload_response_model.dart";

part "sme_upload_to_dms_api.g.dart";

@RestApi()
abstract class SmeUploadToDmsApi {
  factory SmeUploadToDmsApi(Dio dio) = _SmeUploadToDmsApi;

  @POST("sme/sme-dms-upload")
  Future<SmeMediaUploadResponseModel> smeUploadToDms({
    @Body() required Map<String, dynamic> requestValues,
  });
}
