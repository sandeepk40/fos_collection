import "dart:convert";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/record_payment_print_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/record_print_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/media_upload_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_res_model.dart";
import "package:mocktail/mocktail.dart";
import "package:dio/dio.dart";
import "package:retrofit/dio.dart";

import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/services/domain/repository/common_service_repository.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/payment/data/datasource/remote/collect_payment_api.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_entity.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:image_picker/image_picker.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockRecordPrintApi extends Mock implements RecordPrintApi {}

class MockCollectPaymentApi extends Mock implements CollectPaymentApi {}

class MockFileSystem extends Mock implements FileSystem {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

class MockCommonServiceRepository extends Mock
    implements CommonServiceRepository {}

class FakeResponse extends Fake implements Response {}

final idempotentIdResponseSuccess = json.decode('''
   {
     "status": "success",
      "data": {
        "idempotenetId": 123,
        "status": "unique id generated"
      }
   }
   ''');

final recordPtpResponseSuccess = json.decode('''
   {
     "status": "success",
      "data": {
        "message": "ptp recorded successfully"
      }
   }
   ''');

final idempotentIdResponseFailure = json.decode('''
   {
     "status": "error",
     "errorResponse": {
       "code": "123",
       "messages": ["idempotentId failure"]
     }
   }
   ''');

final recordPtpResponseFailure = json.decode('''
   {
     "status": "error",
     "data": {
       "message": "record ptp failure"
     },
     "errorResponse": {
       "code": "123",
       "messages": ["record ptp failure"]
     }
   }
   ''');

final mediaUploadResponseSuccess = json.decode('''
   {
  "status": "success",
  "data": {
    "extension": "jpeg",
    "name": "imageproof",
    "size": "",
    "content": null,
    "s3Key": "imageproof_1705642767075.jpeg"
  }
}
   ''');

final mediaUploadResponseFailure = json.decode('''
   {
     "status": "error",
     "data": {
       "message": ""
     },
     "errorResponse": {
       "code": "123",
       "messages": ["record ptp failure"]
     }
   }
   ''');

final recordPrintResponseSuccess = json.decode('''
   {
     "status": "success",
      "data": {
        "message": "record updated successfully"
      }
   }
   ''');

final recordPrintResponseFailure = json.decode('''
   {
     "status": "error",
     "data": {
       "message": "record update failure"
     },
     "errorResponse": {
       "code": "123",
       "messages": ["record update failure"]
     }
   }
   ''');

HttpResponse<RecordPrintResponseModel> recordPrintSuccessResponse =
    HttpResponse(
  RecordPrintResponseModel.fromJson(recordPrintResponseSuccess),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<RecordPrintResponseModel> recordPrintFailureResponse =
    HttpResponse(
  RecordPrintResponseModel.fromJson(recordPrintResponseFailure),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<RecordPtpIdempotentIdResponseModel> idempotentIdSuccessResponse =
    HttpResponse(
  RecordPtpIdempotentIdResponseModel.fromJson(idempotentIdResponseSuccess),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<RecordPtpIdempotentIdResponseModel> idempotentIdFailureResponse =
    HttpResponse(
  RecordPtpIdempotentIdResponseModel.fromJson(idempotentIdResponseFailure),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<CollectPaymentResponseModel> collectPaymentSuccessResponse =
    HttpResponse(
  CollectPaymentResponseModel.fromJson(collectPaymentResponseSuccess),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<CollectPaymentResponseModel> collectPaymentFailureResponse =
    HttpResponse(
  CollectPaymentResponseModel.fromJson(collectPaymentResponseFailure),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<RecordPtpResponseModel> recordPtpSuccessResponse = HttpResponse(
  RecordPtpResponseModel.fromJson(recordPtpResponseSuccess),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<RecordPtpResponseModel> recordPtpFailureResponse = HttpResponse(
  RecordPtpResponseModel.fromJson(recordPtpResponseFailure),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<MediaUploadResponseModel> mediaUploadSuccessResponse =
    HttpResponse(
  MediaUploadResponseModel.fromJson(mediaUploadResponseSuccess),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<MediaUploadResponseModel> mediaUploadIdFailureResponse =
    HttpResponse(
  MediaUploadResponseModel.fromJson(mediaUploadResponseFailure),
  Response(requestOptions: RequestOptions()),
);

RecordPtpEntity createSampleRecordPtpEntity({
  required String modeOfContact,
  required String disposition,
  required String dispositionCode,
  required String subDisposition,
  required String subDispositionCode,
}) {
  RecordPtpEntity recordPtpEntity = RecordPtpEntity();
  recordPtpEntity.allocatedAccountEntity = AllocatedAccountEntity(
    loanAccountNumber: "HPA101",
    customerEmail: "email@email.com",
    clusterId: "cluster_id",
    customerName: "customerName",
    accountType: "AUTOFIN",
    contactNumberList: [
      ContactNumberEntity(
          id: 1,
          phoneNumber: "1234566789",
          type: kPrimaryNumber,
          isInvalidContactNumber: true)
    ],
  );
  recordPtpEntity.selectModeOfContact = modeOfContact;
  recordPtpEntity.selectPersonContactedEntity =
      ConfigurationsDataCommonEntity("Customer");
  recordPtpEntity.selectDispositionEntity =
      DispositionDataOfflineModelEntity(disposition, dispositionCode, []);
  recordPtpEntity.selectSubDispositionEntity =
      SubDispositionDataOfflineModelEntity(
          subDisposition, subDispositionCode, "", 0, false, false, false);
  recordPtpEntity.amount = 10;
  recordPtpEntity.date = DateTime(2024, 12, 21);
  recordPtpEntity.time = "11:00 AM";
  recordPtpEntity.contactFullAddress =
      "F 56, Padmavati Shpg Centre, Vadodara, Gujarat";
  recordPtpEntity.comments = "call customer non contactable (door locked)";
  recordPtpEntity.selectedVehicleSeenOption = kYes;
  recordPtpEntity.selectVehicleWithEntity =
      ConfigurationsDataCommonEntity("Customer");
  recordPtpEntity.selectedVehicleImages = [
    XFile("test/resources/test_image.png")
  ];
  recordPtpEntity.selectProofOfVisitEntity =
      ConfigurationsDataCommonEntity(kOther);
  recordPtpEntity.selectedProofOfImages = [
    XFile("test/resources/test_image.png")
  ];
  recordPtpEntity.selectedInsuranceClaimFormOption = kYes;
  recordPtpEntity.selectedInsuranceClaimFormImages = [
    XFile("test/resources/test_image.png")
  ];
  recordPtpEntity.selectedHaveSeenFIROption = kYes;
  recordPtpEntity.selectedFIRImages = [XFile("test/resources/test_image.png")];
  recordPtpEntity.selectedDeathCertificateImages = [
    XFile("test/resources/test_image.png")
  ];
  recordPtpEntity.selectedVehicleInsuranceImages = [
    XFile("test/resources/test_image.png")
  ];
  recordPtpEntity.mentionText = "written mentioned text";
  recordPtpEntity.latitude = 123456;
  recordPtpEntity.longitude = 654321;
  recordPtpEntity.userId = "12345";
  recordPtpEntity.selectedSupervisorVisitStatus = true;
  recordPtpEntity.transactionType = [
    TransactionTypeData(name: "", code: 0, value: 0),
  ];
  return recordPtpEntity;
}

final collectPaymentResponseSuccess = json.decode('''
   {
     "status": "success",
      "data": {
        "message": "Autofin Payment processed Successfully"
      }
   }
   ''');

final collectPaymentResponseFailure = json.decode('''
   {
     "status": "error",
     "data": {
       "message": "collect payment failure"
     },
     "errorResponse": {
       "code": "123",
       "messages": ["collect payment failure"]
     }
   }
   ''');

CollectionPaymentEntity createSampleCollectPaymentEntity({
  required RecordPtpEntity recordPtpEntity,
}) {
  var collectPaymentEntity =
      CollectionPaymentEntity(recordPtpEntity: recordPtpEntity);
  collectPaymentEntity.transactionList = [
    TransactionTypeData(
        name: "Installment amount", value: 100, code: 1, dueAmount: 0.0),
    TransactionTypeData(
        name: "Insurance",
        value: 200,
        selectedChildName: "MLS",
        code: 1,
        dueAmount: 0.0),
  ];
  collectPaymentEntity.denominationList = [DenominationEntity("500", 1, 500)];
  collectPaymentEntity.totalNoteAndCoins = 0;
  collectPaymentEntity.totalReceivedAmount = 0;
  collectPaymentEntity.paymentReceiptNumber = "150001";
  collectPaymentEntity.totalTransactionAmount = 0;
  collectPaymentEntity.amountToBeReturned = 0;
  collectPaymentEntity.accountHolderName = "My Name";
  collectPaymentEntity.accountNumber = "87654321";
  collectPaymentEntity.confirmAccountNumber = "87654321";
  collectPaymentEntity.ddNumber = "54321";
  collectPaymentEntity.chequeNumber = "54321";
  collectPaymentEntity.calenderDate = "21/23/2024";
  collectPaymentEntity.ifsc = "ABC000001";
  collectPaymentEntity.bankName = "Bank Name";
  collectPaymentEntity.branchName = "Branch Name";
  collectPaymentEntity.contactNumber = "987654321";
  return collectPaymentEntity;
}
