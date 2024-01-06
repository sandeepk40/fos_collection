import "dart:convert";

import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_entity.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:image_picker/image_picker.dart";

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
  recordPtpEntity.mentionText = "written mentioned text";
  recordPtpEntity.latitude = 123456;
  recordPtpEntity.longitude = 654321;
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
    TransactionType("Installment amount", 100, null),
    TransactionType("Insurance", 200, "MLS"),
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
