import "dart:convert";

import "package:dio/dio.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/disposition/history_details/data/datasource/remote/attachment_download_api.dart";
import "package:fos_collection/features/disposition/history_details/data/datasource/remote/disposition_history_details_api.dart";
import "package:fos_collection/features/disposition/history_details/data/model/attachment_download_res_model.dart";
import "package:fos_collection/features/disposition/history_details/data/model/disposition_history_details_res_model.dart";
import "package:fos_collection/features/disposition/history_details/domain/entities/disposition_history_details_entity.dart";
import "package:fos_collection/features/disposition/history_details/domain/repositories/disposition_history_details_repository.dart";
import "package:fos_collection/features/disposition/history_details/presentation/bloc/disposition_history_details_bloc.dart";
import "package:fos_collection/features/disposition/history_details/presentation/ui/disposition_history_details_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../common/testable_widget_wrapper.dart";

final ptpMomHistroySucsessResponse = json.decode('''{   "status": "success",
  "data": {
    "dispositionHistoryDetails": {
      "loanAccountNumber": "123",
      "personContacted": "Customers Family",
      "referenceNumber": "LOREM15687",
      "modeOfContact": "Visit",
      "creationDate": "2024-02-14T06:13:11.063417",
      "disposition": "Customer Non Contactable",
      "subDisposition": "Door locked",
      "actionCode": "PTP",
      "ptpAmount": 5000,
      "ptpDate": "12 June 2012",
      "followUpDate": "12 June 2012",
      "contactNumber": "9011053047",
      "contactAddress": "Pune",
      "comments": "test",
      "deathCertificate": "1234",
      "latitude": 76.443344,
      "longitude": 78.4040404,
      "vehicleSeen": true,
      "firseen": true,
      "insuranceClaimSeen": false,
      "dispositionDocuments": [ {
		"documentType": "fir",
		"documents" : [
		{
			"name": "",
            "createdDate": "",
            "content": []
		},
		{
			"name": "",
            "createdDate": "",
            "content": []
        }]
      },
      {
		"documentType": "vehicleDocument",
		"documents" : [
		{
			"name": "image1.jpg",
            "createdDate": "",
            "content": []
		},
		{
			"name": "image2.jpg",
            "createdDate": "",
            "content": []
        }]
      },
	  {
		"documentType": "deathCertificate",
		"documents" : [
		{
			"name": "",
            "createdDate": "",
            "content": []
		},
		{
			"name": "",
            "createdDate": "",
            "content": []
        }]
      }]
    }}}''');

final ptpMomHistroyFailureResponse = json.decode('''{"status":"failure","data":{
    }}''');

DispositionHistoryDetailsEntity ptpMomHistoryDataEntity =
    DispositionHistoryDetailsEntity(
        hpaNumber: "",
        createdDate: "",
        modeOfContact: "",
        disposition: "",
        subDisposition: "",
        personContacted: "",
        fieldsData: []);

DispositionHistoryDetailsRespModel ptpMomHistorySuccessRes =
    DispositionHistoryDetailsRespModel.fromJson(ptpMomHistroySucsessResponse);

DispositionHistoryDetailsRespModel ptpMomHistoryFailureRes =
    DispositionHistoryDetailsRespModel.fromJson(ptpMomHistroyFailureResponse);

class MockPtpMomHistoryDetailsApi extends Mock
    implements DispositionHistoryDetailsApi {
  @override
  Future<DispositionHistoryDetailsRespModel> fetchPtpMomHistory(
      String? hpaNumber, String? refrenceNumber) async {
    // TODO: implement fetchPtpMomHistory
    return ptpMomHistorySuccessRes;
  }
}

class MockAttachmentDownloadApi extends Mock implements AttachmentDownloadApi {
  @override
  Future<AttachmentDownloadRespModel> attachmentDownload(
      String? documentVersionId) async {
    return AttachmentDownloadRespModel(
        status: "success", data: AttachmentDataModel(content: "123"));
  }
}

class MockAttachmentDownloadFailureApi extends Mock
    implements AttachmentDownloadApi {
  @override
  Future<AttachmentDownloadRespModel> attachmentDownload(
      String? documentVersionId) async {
    return AttachmentDownloadRespModel(
        status: "failure", data: AttachmentDataModel(content: "123"));
  }
}

class MockPtpMomHistoryApiFailure extends Mock
    implements DispositionHistoryDetailsApi {
  @override
  Future<DispositionHistoryDetailsRespModel> fetchPtpMomHistory(
      String? hpaNumber, String? refrenceNumber) async {
    return ptpMomHistoryFailureRes;
  }
}

class MockPtpMomHistoryBlocBloc extends Mock
    implements DispositionHistoryDetailsBloc {
  MockPtpMomHistoryBlocBloc(
      {DispositionHistoryDetailsRepository? ptpMomHistoryDetailsRepository});
}

class MockNetworkConnectivityInfoNotConnected extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return false;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return false;
  }
}

class MockNetworkConnectivityInfoConnected extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockPtpMomHistoryDetailsActions extends Mock
    implements DispositionHistoryDetailsActions {
  @override
  void onBackButtonTap() {}

  @override
  void onTapRaiseTicketScreen() {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  void openAttachmentScreenView(
      FileType fileType, String base64Data, String fileName) {
    collectionGlobalNavigatorKey.currentState?.push(onTapAttachment);
  }
}

class MockDio extends Mock implements Dio {}
