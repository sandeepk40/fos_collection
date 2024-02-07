import "package:image_picker/image_picker.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/media_upload_entity.dart";
import "../../domain/entities/media_upload_request_entity.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_enums.dart";
import "../../domain/repositories/cloud _upload_repository.dart";
import "../datasource/remote/record_ptp_api.dart";
import "../model/media_upload_response_model.dart";

class CloudUploadRepositoryImpl implements CloudUploadRepository {
  late NetworkConnectivityInfo _networkInfo;
  late RecordPtpApi _dispositionApi;

  CloudUploadRepositoryImpl({
    NetworkConnectivityInfo? networkInfo,
    RecordPtpApi? dispositionApi,
  }) {
    _networkInfo = networkInfo ?? NetworkConnectivityInfo();
    _dispositionApi = dispositionApi ??
        RecordPtpApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result> uploadMediaToS3(RecordPtpEntity recordPtpMomEntity) async {
    List<UploadMediaS3Model> mediaFilesList =
        recordPtpMomEntity.getMediaFiles();
    List<Future<Result>> typeofMediaFiles = [];
    for (var mediaFiles in mediaFilesList) {
      typeofMediaFiles.add(_uploadMediaFiles(
          imagesList: mediaFiles.mediaFilesList,
          mediaType: mediaFiles.uploadMediaType));
    }
    Fail? fail;
    await Future.wait([...typeofMediaFiles]).then((results) {
      for (var result in results) {
        if (result is Fail) {
          fail = result;
          return;
        }
      }
      for (var result in results) {
        if (result is Success<Map<UploadMediaType, List<MediaUploadEntity>>>) {
          recordPtpMomEntity.setMediaFilesToEntity(result.data);
        }
      }
    });
    if (fail != null) {
      return Result.failure(
          ErrorResponse(fail?.errorCode ?? "", [fail?.errorMessage ?? ""]));
    } else {
      return Result.success(null);
    }
  }

  Future<Result<Map<UploadMediaType, List<MediaUploadEntity>>>>
      _uploadMediaFiles({
    required List<XFile> imagesList,
    required UploadMediaType mediaType,
  }) async {
    List<Future<Result>> uploadMedia = [];
    for (var image in imagesList) {
      String base64Url = CommonUtils.getImageToBase64(image);
      String? fileType = CommonUtils.getFileExtension(image.path);
      String fileName = image.name;
      uploadMedia.add(_getMediaUploadDetails(
          mediaUploadRequestEntity: MediaUploadRequestEntity(
              name: fileName, content: base64Url, extension: fileType)));
    }

    List<MediaUploadEntity> uploadedMediaEntity = [];
    Fail? fail;
    await Future.wait([...uploadMedia])
        .then((results) => results.forEach((result) {
              if (result is Success<MediaUploadEntity>) {
                uploadedMediaEntity.add(result.data);
              } else if (result is Fail) {
                fail = result;
                return;
              }
            }));
    if (fail != null) {
      return Result.failure(
          ErrorResponse(fail?.errorCode ?? "", [fail?.errorMessage ?? ""]));
    }
    return Result.success({mediaType: uploadedMediaEntity});
  }

  Future<Result<MediaUploadEntity>> _getMediaUploadDetails(
      {MediaUploadRequestEntity? mediaUploadRequestEntity}) async {
    if (mediaUploadRequestEntity == null) {
      return Result.failure(ErrorResponse("", [kPtpFailure]));
    }
    var requestBody = mediaUploadRequestEntity.toJson();
    if (await _networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      var responseModel = await _dispositionApi.uploadMediaFilesToS3(
          requestValues: requestBody);
      MediaUploadResponseModel mediaUploadResponseModel = responseModel.data;
      switch (checkResponseStatus(
          mediaUploadResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          MediaUploadEntity mediaUploadEntity = MediaUploadEntity();
          mediaUploadEntity.imageExtension =
              mediaUploadResponseModel.mediaUploadResponseData?.extension;
          mediaUploadEntity.imageName =
              mediaUploadResponseModel.mediaUploadResponseData?.name;
          mediaUploadEntity.imageS3key =
              mediaUploadResponseModel.mediaUploadResponseData?.s3Key;
          return Result.success(mediaUploadEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              mediaUploadResponseModel.status ?? "",
              mediaUploadResponseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
