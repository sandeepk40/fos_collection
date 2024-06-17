import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/disposition_history_details_entity.dart";
import "../../domain/entities/disposition_history_field_data.dart";
import "../../domain/entities/disposition_history_field_entity.dart";
import "../../domain/repositories/disposition_history_details_repository.dart";
import "../datasource/remote/disposition_history_details_api.dart";
import "../model/disposition_history_details_res_model.dart";

class DispositionHistoryDetailsRepositoryImpl
    extends DispositionHistoryDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late DispositionHistoryDetailsApi _dispositionHistoryDetailsApi;

  DispositionHistoryDetailsRepositoryImpl(
      {required this.networkInfo,
      DispositionHistoryDetailsApi? dispositionHistoryDetailsApi}) {
    _dispositionHistoryDetailsApi = dispositionHistoryDetailsApi ??
        DispositionHistoryDetailsApi(
            CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result<DispositionHistoryDetailsEntity>>
      fetchDispositionHistoryDetails(
          String hpaNumber, String referenceNumber) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(
          ErrorResponse(noInternetConnection, [noInternetConnection]));
    }

    try {
      DispositionHistoryDetailsRespModel response =
          await _dispositionHistoryDetailsApi.fetchPtpMomHistory(
              hpaNumber, referenceNumber);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapPtpMomHistoryDetailsEntity(
              response.data!.dispositionHistoryDetails));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  DispositionHistoryDetailsEntity mapPtpMomHistoryDetailsEntity(
      HistoryDetailsModel ptpMomHistoryDetailsModel) {
    List<DispositionHistoryFieldData> listFields = [];
    List<String> fieldsTitle = [];
    fieldsTitle = CommonUtils.getFieldsHistoryDetails(
        ptpMomHistoryDetailsModel.modeOfContact,
        ptpMomHistoryDetailsModel.disposition,
        ptpMomHistoryDetailsModel.subDisposition);
    for (String control in fieldsTitle) {
      switch (control) {
        case kPersonContacted:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue:
                  ptpMomHistoryDetailsModel.personContacted.toString()));
          break;
        case kDisposition:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: ptpMomHistoryDetailsModel.disposition.toString()));
          break;
        case kSubDisposition:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: ptpMomHistoryDetailsModel.subDisposition.toString()));
          break;
        case kAmount:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: ptpMomHistoryDetailsModel.ptpAmount.toString()));
          break;
        case kPtpDate:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: DateTimeHelper.changeDateFormat(
                  ptpMomHistoryDetailsModel.ptpDate)));
          break;
        case kFollowUpDate:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: DateTimeHelper.changeDateFormat(
                  ptpMomHistoryDetailsModel.followUpDate)));
          break;
        case kTime:
          listFields.add(DispositionHistoryFieldData(
              title: control, titleValue: ptpMomHistoryDetailsModel.time));
          break;
        case kChooseAddress:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: ptpMomHistoryDetailsModel.contactAddress));
          break;
        case kAddComments:
          listFields.add(DispositionHistoryFieldData(
              title: control, titleValue: ptpMomHistoryDetailsModel.comments));
          break;
        case kCustomerCriticallyIll:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              attachmentEnity: getDispositionDocuments(
                  ptpMomHistoryDetailsModel.dispositionDocuments,
                  PtpMomHistoryAttachmentTypes.medicalReport)));
          break;
        case kVehicleInsurance:
          List<DispositionHistoryFieldEntity> insuranceImage =
              getDispositionDocuments(
                  ptpMomHistoryDetailsModel.dispositionDocuments,
                  PtpMomHistoryAttachmentTypes.vehicleInsuranceImage);
          if (insuranceImage.isNotEmpty) {
            listFields.add(DispositionHistoryFieldData(
                title: control, attachmentEnity: insuranceImage));
          }
          break;
        case kVehicleSeizedByGovt:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              attachmentEnity: getDispositionDocuments(
                  ptpMomHistoryDetailsModel.dispositionDocuments,
                  PtpMomHistoryAttachmentTypes.vehicleSeizeDocument)));
          break;
        case kCustomerHasSubleasedTheVehicle:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              attachmentEnity: getDispositionDocuments(
                  ptpMomHistoryDetailsModel.dispositionDocuments,
                  PtpMomHistoryAttachmentTypes.notaryAgreement)));
          break;
        case kRequestSuperVisorVisit:
          if (ptpMomHistoryDetailsModel.enableSRVisit == true) {
            listFields.add(DispositionHistoryFieldData(
                title: control,
                titleValue: ptpMomHistoryDetailsModel.enableSRVisit));
          }
          break;
        case kHaveYouSeenVehicle:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: ptpMomHistoryDetailsModel.vehicleSeen));
          if (ptpMomHistoryDetailsModel.vehicleSeen) {
            listFields.add(DispositionHistoryFieldData(
                title: kVehicleWith,
                titleValue: ptpMomHistoryDetailsModel.vehicleIsWith));

            listFields.add(DispositionHistoryFieldData(
                title: kVehicleImage,
                attachmentEnity: getDispositionDocuments(
                    ptpMomHistoryDetailsModel.dispositionDocuments,
                    PtpMomHistoryAttachmentTypes.vehicleDocument)));
          }
          break;
        case kConatctNumber:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: ptpMomHistoryDetailsModel.contactNumber));
          break;
        case kImageProof:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              attachmentEnity: getDispositionDocuments(
                  ptpMomHistoryDetailsModel.dispositionDocuments,
                  PtpMomHistoryAttachmentTypes.imageProof)));
          break;
        case kProofOfVisitType:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: ptpMomHistoryDetailsModel.visitTypeProof));
          if (ptpMomHistoryDetailsModel.visitTypeProof == kOther) {
            listFields.add(DispositionHistoryFieldData(
                title: kPleaseMention,
                titleValue: ptpMomHistoryDetailsModel.mentionText));
          }
          break;
        case kSeenInsuranceClaimForm:
          listFields.add(DispositionHistoryFieldData(
              title: control,
              titleValue: ptpMomHistoryDetailsModel.insuranceClaimSeen));
          if (ptpMomHistoryDetailsModel.insuranceClaimSeen) {
            List<DispositionHistoryFieldEntity> insuranceClaimDocument =
                getDispositionDocuments(
                    ptpMomHistoryDetailsModel.dispositionDocuments,
                    PtpMomHistoryAttachmentTypes.insuranceClaim);
            if (insuranceClaimDocument.isNotEmpty) {
              listFields.add(DispositionHistoryFieldData(
                  title: kInsuranceClaimImage,
                  attachmentEnity: insuranceClaimDocument));
            }
          }
          break;
        case kHaveYouSeenFIR:
          listFields.add(DispositionHistoryFieldData(
              title: control, titleValue: ptpMomHistoryDetailsModel.firSeen));
          if (ptpMomHistoryDetailsModel.firSeen) {
            listFields.add(DispositionHistoryFieldData(
                title: kFirImage,
                attachmentEnity: getDispositionDocuments(
                    ptpMomHistoryDetailsModel.dispositionDocuments,
                    PtpMomHistoryAttachmentTypes.fir)));
          }
          break;
        case kDeathCertificateText:
          List<DispositionHistoryFieldEntity> deathCertificate =
              getDispositionDocuments(
                  ptpMomHistoryDetailsModel.dispositionDocuments,
                  PtpMomHistoryAttachmentTypes.deathCertificate);
          if (deathCertificate.isNotEmpty) {
            listFields.add(DispositionHistoryFieldData(
                title: kDeathCertificateText,
                attachmentEnity: deathCertificate));
          }
          break;
        case kFIRDocument:
          List<DispositionHistoryFieldEntity> firDocument =
              getDispositionDocuments(
                  ptpMomHistoryDetailsModel.dispositionDocuments,
                  PtpMomHistoryAttachmentTypes.fir);
          if (firDocument.isNotEmpty) {
            listFields.add(DispositionHistoryFieldData(
                title: kFirImage, attachmentEnity: firDocument));
          }
          break;
      }
    }

    DispositionHistoryDetailsEntity ptpMomHistoryDetailsEntity =
        DispositionHistoryDetailsEntity(
            hpaNumber: ptpMomHistoryDetailsModel.loanAccountNumber,
            createdDate: ptpMomHistoryDetailsModel.creationDate,
            modeOfContact: ptpMomHistoryDetailsModel.modeOfContact,
            disposition: ptpMomHistoryDetailsModel.disposition,
            subDisposition: ptpMomHistoryDetailsModel.subDisposition,
            personContacted: ptpMomHistoryDetailsModel.personContacted,
            fieldsData: listFields);
    return ptpMomHistoryDetailsEntity;
  }

  List<DispositionHistoryFieldEntity> getDispositionDocuments(
      List<DispositionDocuments> dispositionDocuments,
      PtpMomHistoryAttachmentTypes ptpMomHistoryAttachmentTypes) {
    List<DispositionHistoryFieldEntity> attachmentEntities = [];
    for (DispositionDocuments disposition in dispositionDocuments) {
      if (ptpMomHistoryAttachmentTypes.name == disposition.documentType) {
        for (Documents document in disposition.documents) {
          DispositionHistoryFieldEntity attachmentEntity =
              DispositionHistoryFieldEntity(
                  createdDate: document.createdDate,
                  name: document.name,
                  documentVersionId: document.documentVersionId);
          attachmentEntities.add(attachmentEntity);
        }
        break;
      }
    }
    return attachmentEntities;
  }
}
