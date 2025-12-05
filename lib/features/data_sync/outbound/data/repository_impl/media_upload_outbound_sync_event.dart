import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/record_ptp_db.dart";
import "package:path/path.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/error/network_error_helper.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../common/services/domain/repository/common_service_repository.dart";
import "../../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../../disposition/record_ptp/data/model/media_upload_response_model.dart";
import "../../domain/repository/outbound_sync_event.dart";

class UploadMediaModel {
  String? filePath;
  String? extension;
  String? name;
  String? size;
  String? content;

  UploadMediaModel(
      {this.filePath, this.extension, this.name, this.size, this.content});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {
      "extension": extension ?? "",
      "name": name ?? "",
      "size": size ?? "",
      "content": content ?? "",
    };
    return data;
  }
}

class UploadMediaResponseModel {
  String? filePath;
  MediaUploadResponseModel? responseModel;

  UploadMediaResponseModel({this.filePath, this.responseModel});
}

class MediaUploadOutboundSyncEventImpl implements MediaUploadOutboundSyncEvent {
  late CommonServiceRepository commonServiceRepository;
  late RecordPtpApi recordPtpApi;
  late OutboundSyncEventDBSource dbSource;
  late FileHandler fileHandler;

  MediaUploadOutboundSyncEventImpl({
    required this.recordPtpApi,
    required this.commonServiceRepository,
    required this.dbSource,
    required this.fileHandler,
  });

  List<UploadMediaModel> createUploadMediaModels(
      {required List<RecordPtpFileDB> dbImages}) {
    List<UploadMediaModel> uploadFiles = [];
    if (dbImages.isNotEmpty) {
      for (var element in dbImages) {
        if (element.s3Key?.isEmpty ?? true) {
          uploadFiles.add(UploadMediaModel(
              filePath: element.filePath, name: element.fileName));
        }
      }
    }
    return uploadFiles;
  }

  @override
  Future<bool> execute({required String id, required String recordType}) async {
    List<UploadMediaModel> uploadFiles = [];
    if (recordType == OutboundSyncEventDBConstants.ptp) {
      var dbModel = dbSource.getPtpRecord(id: id);
      if (dbModel != null) {
        uploadFiles.addAll(
            createUploadMediaModels(dbImages: dbModel.deathCertificateImages));
        uploadFiles
            .addAll(createUploadMediaModels(dbImages: dbModel.firImages));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.insuranceClaimFormImages));
        uploadFiles
            .addAll(createUploadMediaModels(dbImages: dbModel.vehicleImages));
        uploadFiles.addAll(
            createUploadMediaModels(dbImages: dbModel.visitProofImages));
        uploadFiles.addAll(
            createUploadMediaModels(dbImages: dbModel.vehicleInsuranceImages));
        uploadFiles.addAll(
            createUploadMediaModels(dbImages: dbModel.medicalReportImages));
        uploadFiles.addAll(
            createUploadMediaModels(dbImages: dbModel.notaryAgreementImages));
        uploadFiles.addAll(
            createUploadMediaModels(dbImages: dbModel.vehicleSeizeImages));
        uploadFiles.addAll(
            createUploadMediaModels(dbImages: dbModel.surrenderLetterImages));
      }
    } else {
      var dbModel = dbSource.getCollectPayment(id: id);
      if (dbModel != null) {
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.deathCertificateImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.firImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.insuranceClaimFormImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.vehicleImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.visitProofImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.vehicleInsuranceImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.medicalReportImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.notaryAgreementImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.vehicleSeizeImages ?? []));
        uploadFiles.addAll(createUploadMediaModels(
            dbImages: dbModel.recordPtpDB?.surrenderLetterImages ?? []));
      }
    }
    if (uploadFiles.isNotEmpty) {
      return _getMediaUploadDetails(uploadFiles: uploadFiles);
    }
    return true;
  }

  Future<bool> _getMediaUploadDetails(
      {required List<UploadMediaModel> uploadFiles}) async {
    List<Future<Result>> uploadMedia = [];
    for (var image in uploadFiles) {
      String? base64String = await fileHandler.base64StringFromDocumentDir(
          lastFilePath: image.filePath ?? "");
      String fileType = CommonUtils.getFileExtension(image.filePath ?? "");
      String fileName = basename(image.filePath ?? "");
      uploadMedia.add(getMediaUploadDetails(
          mediaModel: UploadMediaModel(
              name: fileName,
              content: base64String,
              extension: fileType,
              filePath: image.filePath)));
    }
    bool anyFailure = false;
    await Future.wait([...uploadMedia]).then((results) async {
      for (var result in results) {
        if (result is Success<UploadMediaResponseModel>) {
          await dbSource.updateFileDB(
            filePath: result.data.filePath ?? "",
            s3Key: result.data.responseModel?.mediaUploadResponseData?.s3Key,
            fileName: result.data.responseModel?.mediaUploadResponseData?.name,
          );
          await fileHandler.deleteFileFromDocumentDir(
              lastFilePath: result.data.filePath ?? "");
        } else if (result is Fail) {
          anyFailure = true;
        }
      }
    });
    return !anyFailure;
  }

  Future<Result<UploadMediaResponseModel>> getMediaUploadDetails(
      {UploadMediaModel? mediaModel}) async {
    var requestBody = mediaModel?.toJson();
    try {
      var httpResponse =
          await recordPtpApi.uploadMediaFilesToS3(requestValues: requestBody!);
      MediaUploadResponseModel responseModel = httpResponse.data;
      switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          UploadMediaResponseModel uploadMediaResponseModel =
              UploadMediaResponseModel(
                  filePath: mediaModel?.filePath, responseModel: responseModel);
          return Result.success(uploadMediaResponseModel);
        case APIStatus.failure:
          if (NetworkErrorHelper.isErrorFromBackendAndApigee(
              responseModel.status)) {
            await commonServiceRepository.saveErrorApiDetailsIntoDB(
                requestBody: requestBody,
                response: httpResponse.response,
                page: ApiPageConstants.recordPtpPage);
          }
          return Result.failure(ErrorResponse(responseModel.status ?? "",
              responseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
