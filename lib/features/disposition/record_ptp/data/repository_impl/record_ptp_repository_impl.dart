import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";
import "package:flutter/foundation.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../../core/utils/file_handler/file_system.dart";
import "../../../../../network/network_service.dart";
import "../../../../accounts/account_details/data/model/account_details_response_model.dart";
import "../../../../accounts/account_details/domain/entities/contact_address_entity.dart";
import "../../../../common/ptp_disposition_constants.dart";
import "../../../../data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "../../domain/entities/customer_traceable_entity.dart";
import "../../domain/entities/media_upload_entity.dart";
import "../../domain/entities/media_upload_request_entity.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_enums.dart";
import "../../domain/entities/record_ptp_hpa_search_entity.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/entities/supervisor_visit_entity.dart";
import "../../domain/repositories/record_ptp_repository.dart";
import "../datasource/remote/record_ptp_api.dart";
import "../model/cutsomer_traceable_response_model.dart";
import "../model/media_upload_response_model.dart";
import "../model/record_ptp_idempotent_res_model.dart";
import "../model/record_ptp_response_model.dart";
import "../model/supervisor_visit_response_model.dart";

class RecordPtpMomRepositoryImpl extends RecordPtpRepository {
  final NetworkConnectivityInfo networkInfo;
  late RecordPtpApi _recordPtpMomApi;
  late OutboundSyncEventDBSource _dataSource;
  late FileHandler _fileHandler;

  RecordPtpMomRepositoryImpl(
      {required this.networkInfo,
      RecordPtpApi? recordPtpMomApi,
      OutboundSyncEventDBSource? dataSource,
      FileHandler? fileHandler}) {
    _recordPtpMomApi = recordPtpMomApi ??
        RecordPtpApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
    _dataSource = dataSource ??
        OutboundSyncEventDBSourceImpl(buildNumber: databaseSchemaVersion);
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
  }

  RecordPtpHpaSearchEntity mapAccountDetailsEntity(
      AccountDetailsData? accountData) {
    return RecordPtpHpaSearchEntity(
      hpaNumber: accountData?.loanAccountNumber,
      accountType: accountData?.accountType,
      overDueAmount: accountData?.loanDetails?.totalOverdue.toString(),
      lineOfBusiness: accountData?.loanDetails?.lineOfBusiness,
      contractStatus: accountData?.loanDetails?.contractStatus,
      repoStatus: accountData?.loanDetails?.repoStatus,
      aic: accountData?.loanDetails?.aic,
      legalCharges: accountData?.loanDetails?.legalCharges,
      vehicleReleaseCharges: accountData?.loanDetails?.vehicleReleaseCharges,
      cashHandlingCharges: accountData?.loanDetails?.cashHandlingCharges,
      currentDemand: accountData?.loanDetails?.currentDemand,
      overdueDemand: accountData?.loanDetails?.overdueDemand,
      chequeReturnCharges: accountData?.loanDetails?.chequeReturnCharges,
      contactAddressEntity: accountData?.primaryBorrower?.contactAddress
          ?.map((e) => ContactAddressEntity(
              type: e.type,
              state: e.state,
              city: e.city,
              addressLine2: e.addressLine2,
              addressLine1: e.addressLine1))
          .toList(),
      contactNumberEntity: accountData?.primaryBorrower?.contactNumber
          ?.map((e) =>
              ContactNumberEntity(type: e.type, phoneNumber: e.phoneNumber))
          .toList(),
      legalInitiated: "", //TODO: need to add from server
    );
  }

  @override
  Future<Result<RecordPtpResponseModel>> recordPtpMom(
      {RecordPtpEntity? recordPtpEntity}) async {
    if (recordPtpEntity == null) {
      return Result.failure(ErrorResponse("", [kPtpFailure]));
    }
    if (await networkInfo.isConnected() == false) {
      return recordPtpInOffline(recordPtpEntity: recordPtpEntity);
      // return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    await _uploadMediaToS3(recordPtpEntity);
    var requestBody = recordPtpEntity.toJson();
    try {
      int? idempotentId;
      var idempotentIdResponse = await _recordPtpMomApi
          .createRecordPtpUniqueIdempotentId(requestType: "disposition");
      RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
          idempotentIdResponse.data;

      switch (checkResponseStatus(
          idempotentIdResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          idempotentId = idempotentIdResponseModel.data?.idempotenetId ?? 0;
          break;
        case APIStatus.failure:
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }

      var httpResponse = await _recordPtpMomApi.recordPtp(
          idempotencyId: idempotentId, requestValues: requestBody);
      RecordPtpResponseModel responseModel = httpResponse.data;
      switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
          if (responseModel.status != NetworkConstants.error) {
            // error from backend and ERROR from apigee
            return await recordPtpInOffline(recordPtpEntity: recordPtpEntity);
          }
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<MediaUploadEntity>> getMediaUploadDetails(
      {MediaUploadRequestEntity? mediaUploadRequestEntity}) async {
    if (mediaUploadRequestEntity == null) {
      return Result.failure(ErrorResponse("", [kPtpFailure]));
    }
    var requestBody = mediaUploadRequestEntity.toJson();
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      if (kDebugMode) {
        print("API call Started: ${DateTime.now()}");
      }
      var responseModel =  await _recordPtpMomApi.uploadMediaFilesToS3(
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
              mediaUploadResponseModel.errorResponse?.code ?? "",
              mediaUploadResponseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<CustomerTraceableEntity>> getCustomerTraceableDetails(
      {String? hpaNumber, String? dispositionType, String? contactMode}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      CustomerTraceableResponseModel customerTraceableResponseModel =
          await _recordPtpMomApi.getCustomerTraceableDetails(
              hpaNumber: hpaNumber,
              dispositionType: dispositionType,
              contactMode: contactMode);
      switch (checkResponseStatus(
          customerTraceableResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          CustomerTraceableEntity customerTraceableEntity =
              CustomerTraceableEntity();
          customerTraceableEntity.status =
              CommonUtils.getCustomerTraceableStatus(
                  customerTraceableResponseModel.data ?? "");
          return Result.success(customerTraceableEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              customerTraceableResponseModel.errorResponse?.code ?? "",
              customerTraceableResponseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<SuperVisorVisitEntity>> getSuperVisorVisitDetails(
      {String? hpaNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      SuperVisorVisitResponseModel superVisorVisitResponseModel =
          await _recordPtpMomApi.getSuperVisorVisitDetails(
              hpaNumber: hpaNumber);
      switch (checkResponseStatus(
          superVisorVisitResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          SuperVisorVisitEntity superVisorVisitEntity = SuperVisorVisitEntity();
          superVisorVisitEntity.status = CommonUtils.getSuperVisorStatusType(
              superVisorVisitResponseModel.data ?? "");
          return Result.success(superVisorVisitEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              superVisorVisitResponseModel.errorResponse?.code ?? "",
              superVisorVisitResponseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Future<Result<RecordPtpResponseModel>> recordPtpInOffline(
      {required RecordPtpEntity recordPtpEntity}) async {
    var dbModel = await RecordPtpRequestMapper(fileHandler: _fileHandler)
        .createRecordPtp(recordPtpEntity: recordPtpEntity);
    await _dataSource.addPtpRecord(dbModel: dbModel);
    return Result.success(RecordPtpResponseModel(
        status: "success",
        recordPtpMomResponseData:
            RecordPtpMomResponseData(message: kPtpRecordedSuccessfully)));
  }

  @override
  Future<Result<void>> offlineRestriction() async {
    if (await networkInfo.isConnected() == false) {
      var collectPayments = _dataSource.unSyncCollectPayments();
      if (collectPayments.length >=
          DispositionConfig.kFEsOfflineNoOfRecipeCollectionLimit) {
        return Result.failure(ErrorResponse("ER001", []));
      }
      double totalCollectedAmount = _getTotalCollectedAmount(collectPayments);
      if (totalCollectedAmount >=
          DispositionConfig.kFEsOfflineAmountCollectionLimit) {
        return Result.failure(ErrorResponse("ER002", []));
      }
    }
    return Result.success(null);
  }

  double _getTotalCollectedAmount(List<CollectPaymentDB> collectPayments) {
    if (collectPayments.isNotEmpty) {
      return collectPayments
          .map((e) => e.totalTransactionAmount ?? 0)
          .reduce((value, element) => value + element);
    } else {
      return 0;
    }
  }

  @override
  Future<bool> checkOnline() async {
    return networkInfo.isConnected();
  }

  Future<void> _uploadMediaToS3(RecordPtpEntity recordPtpMomEntity) async {
    RecordPtpWhichForm? whichCase = recordPtpMomEntity.whichFormCase();
    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayVisit:
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
      case RecordPtpWhichForm.followupVisit:
      case RecordPtpWhichForm.paymentDoneByCustomerVisit:
      case RecordPtpWhichForm.sendPaymentLinkVisit:
      case RecordPtpWhichForm.collectPaymentVisit:
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          recordPtpMomEntity.uploadedVehicleImages = uploadedMediaList;
        }
        break;
      case RecordPtpWhichForm.willNotPayVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
              recordPtpMomEntity.selectedInsuranceClaimFormImages.isNotEmpty) {
            var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedInsuranceClaimFormImages);
            recordPtpMomEntity.uploadedInsuranceClaimFormImages = uploadedMediaList;
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          if (recordPtpMomEntity.selectedHaveSeenFIROption == kYes &&
              recordPtpMomEntity.selectedFIRImages.isNotEmpty) {
            var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedFIRImages);
            recordPtpMomEntity.uploadedFIRImages = uploadedMediaList;
          }
        }
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          recordPtpMomEntity.uploadedVehicleImages = uploadedMediaList;
        }
        break;
      case RecordPtpWhichForm.canNotPayCall:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kCustomerExpired) {
          if (recordPtpMomEntity.selectedDeathCertificateImages.isNotEmpty) {
            var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedDeathCertificateImages);
            recordPtpMomEntity.uploadedDeathCertificateImages = uploadedMediaList;
          }
        }
        break;
      case RecordPtpWhichForm.canNotPayVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
              recordPtpMomEntity.selectedInsuranceClaimFormImages.isNotEmpty) {
            var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedInsuranceClaimFormImages);
            recordPtpMomEntity.uploadedInsuranceClaimFormImages = uploadedMediaList;
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          if (recordPtpMomEntity.selectedHaveSeenFIROption == kYes &&
              recordPtpMomEntity.selectedFIRImages.isNotEmpty) {
            var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedFIRImages);
            recordPtpMomEntity.uploadedFIRImages = uploadedMediaList;
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kCustomerExpired) {
          if (recordPtpMomEntity.selectedDeathCertificateImages.isNotEmpty) {
            var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedDeathCertificateImages);
            recordPtpMomEntity.uploadedDeathCertificateImages = uploadedMediaList;
          }
        }
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
          recordPtpMomEntity.uploadedVehicleImages = uploadedMediaList;
        }

        break;
      case RecordPtpWhichForm.customerNonContactableVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kDoorLocked) {
          var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedProofOfImages);
          recordPtpMomEntity.uploadedProofOfImages = uploadedMediaList;
          if (recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
            var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            recordPtpMomEntity.uploadedVehicleImages = uploadedMediaList;
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kCustomerNotAvailableAddress ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerOutOFStation ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerNotTrackableAndVehicleTraceable) {
          if (recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
            var uploadedMediaList =  await _uploadMediaFiles(recordPtpMomEntity.selectedVehicleImages);
            recordPtpMomEntity.uploadedVehicleImages = uploadedMediaList;
          }
        }
        break;
      default:
        break;
    }
  }

  String _getFileExtension(String fileName) {
    return ".${fileName.split('.').last}";
  }

  Future<List<MediaUploadEntity>> _uploadMediaFiles(List<XFile> imagesList) async {
    List<MediaUploadEntity> uploadedMediaEntity = [];
    List<Future<Result<MediaUploadEntity>>> uploadMedia = [];
    for (var image in imagesList) {
      String base64Url = CommonUtils.getImageToBase64(image);
      String? fileType = _getFileExtension(image.path);
      String fileName = image.name;
      uploadMedia.add(getMediaUploadDetails(
          mediaUploadRequestEntity: MediaUploadRequestEntity(
              name: fileName, content: base64Url, extension: fileType)));
    }

    await Future.wait([...uploadMedia]).then((results) => results.forEach((result) {
      if (result is Success<MediaUploadEntity>) {
        if (kDebugMode) {
          print("+++++++++: ${result.data}");
          print("+++++++++: ${DateTime.now()}");
        }
        uploadedMediaEntity.add(result.data);
      }
    }));

    return uploadedMediaEntity;
  }
}
