import "package:image_picker/image_picker.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../network/network_service.dart";

import "../../../../../../disposition/record_ptp/domain/entities/media_upload_entity.dart";
import "../../../../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../domain/entiities/sme_media_upload_request_entity.dart";
import "../../domain/repositories/sme_cloud_upload_repository.dart";
import "../datasource/sme_upload_to_dms_api.dart";
import "../model/sme_media_upload_response_model.dart";

class SmeCloudUploadRepositoryImpl implements SmeCloudUploadRepository {
  late NetworkConnectivityInfo _networkInfo;
  late SmeUploadToDmsApi _uploadToDmsApi;

  SmeCloudUploadRepositoryImpl({
    NetworkConnectivityInfo? networkInfo,
    SmeUploadToDmsApi? uploadToDmsApi,
  }) {
    _networkInfo = networkInfo ?? NetworkConnectivityInfo();
    _uploadToDmsApi = uploadToDmsApi ??
        SmeUploadToDmsApi(
            CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result> uploadMediaToSmeDms(RecordPtpEntity recordPtpMomEntity) async {
    List<UploadMediaS3Model> mediaFilesList =
        recordPtpMomEntity.getMediaFiles();
    List<Future<Result>> typeofMediaFiles = [];
    for (var mediaFiles in mediaFilesList) {
      typeofMediaFiles.add(_uploadMediaFiles(
        imagesList: mediaFiles.mediaFilesList,
        mediaType: mediaFiles.uploadMediaType,
        hpa: recordPtpMomEntity.allocatedAccountEntity?.loanAccountNumber ?? "",
        clusterId: recordPtpMomEntity.allocatedAccountEntity?.clusterId ?? "",
      ));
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
    required String hpa,
    required String clusterId,
  }) async {
    List<Future<Result>> uploadMedia = [];
    for (var (index, image) in imagesList.indexed) {
      String base64Url = CommonUtils.getImageToBase64(image);
      String fileName = image.name;
      uploadMedia.add(_getMediaUploadDetails(
          mediaUploadRequestEntity: SmeMediaUploadRequestEntity(
              name: fileName,
              content: base64Url,
              hpa: hpa,
              clusterId: clusterId,
              index: index.toString())));
    }

    List<MediaUploadEntity> uploadedMediaEntity = [];
    Fail? fail;
    await Future.wait([...uploadMedia]).then((results) {
      for (final result in results) {
        if (result is Success<MediaUploadEntity>) {
          uploadedMediaEntity.add(result.data);
        } else if (result is Fail) {
          fail = result;
          return;
        }
      }
    });
    if (fail != null) {
      return Result.failure(
          ErrorResponse(fail?.errorCode ?? "", [fail?.errorMessage ?? ""]));
    }
    return Result.success({mediaType: uploadedMediaEntity});
  }

  Future<Result<MediaUploadEntity>> _getMediaUploadDetails(
      {SmeMediaUploadRequestEntity? mediaUploadRequestEntity}) async {
    if (mediaUploadRequestEntity == null) {
      return Result.failure(ErrorResponse("", [kPtpFailure]));
    }
    var requestBody = mediaUploadRequestEntity.toJson();
    if (await _networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      var responseModel =
          await _uploadToDmsApi.smeUploadToDms(requestValues: requestBody);
      SmeMediaUploadResponseModel mediaUploadResponseModel = responseModel;
      switch (checkResponseStatus(
          mediaUploadResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          MediaUploadEntity mediaUploadEntity = MediaUploadEntity();
          mediaUploadEntity.imageS3key =
              mediaUploadResponseModel.mediaUploadResponseData?.docId;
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
