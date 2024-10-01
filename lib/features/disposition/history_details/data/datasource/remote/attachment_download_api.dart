import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/attachment_download_res_model.dart";

part "attachment_download_api.g.dart";

@RestApi()
abstract class AttachmentDownloadApi {
  factory AttachmentDownloadApi(Dio dio) = _AttachmentDownloadApi;

  @GET("document/dmsdownloadfile")
  Future<AttachmentDownloadRespModel> attachmentDownload(
      @Query("documentVersionId") String? documentVersionId);
}
