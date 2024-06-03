import "dart:convert";
import "dart:typed_data";

import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import '../../../../../network/network_service.dart';
import '../../domain/entities/attachment_download_entity.dart';
import '../../domain/repositories/attachment_download_repository.dart';
import '../datasource/remote/attachment_download_api.dart';
import '../model/attachment_download_res_model.dart';

class AttachmentDownloadRepositoryImpl extends AttachmentDownloadRepository {
  final NetworkConnectivityInfo networkInfo;
  late AttachmentDownloadApi _attachmentDownloadApi;

  AttachmentDownloadRepositoryImpl(
      {required this.networkInfo,
      AttachmentDownloadApi? attachmentDownloadApi}) {
    _attachmentDownloadApi = attachmentDownloadApi ??
        AttachmentDownloadApi(
            CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result<AttachmentDownloadEntity>> attachmentDownload(
      String documentVersionId) async {
    try {
      AttachmentDownloadRespModel response =
          await _attachmentDownloadApi.attachmentDownload(documentVersionId);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          final pdfToList =
              json.decode(response.data?.content ?? "").cast<int>().toList();
          return Result.success(AttachmentDownloadEntity(
            attachmentData: Uint8List.fromList(pdfToList),
          ));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
