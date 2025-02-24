import "dart:convert";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:dio/dio.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/cloud_upload_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/record_ptp_repository_manager.dart";
import "package:fos_collection/features/payment/data/datasource/remote/collect_payment_api.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_res_model.dart";
import "package:fos_collection/features/payment/data/model/receipt_number_res_model.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_enum.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:fos_collection/features/payment/domain/repositories/payment_repository_manager.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/payment_screen_actions.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:retrofit/dio.dart";

import "../../common/testable_widget_wrapper.dart";

final collectPaymentSubmitResponse =
    json.decode('''{"status":"success","data":{"receiptNumbers":{
    "AUTOFIN":["123354"],
    "FINNONE":["645654"]
    }}}''');

final collectPaymentSubmitResponseFailure = json.decode(
    '''{"status":"error","errorResponse" : {"messages" : [],"code":""},"data":{"receiptNumbers":{
    "AUTOFIN":["123354"],
    "FINNONE":["645654"]
    }}}''');

AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
    accountName: "Balram",
    loanAccountNumber: "LOREM123456354",
    amount: "10000",
    dDate: "23 Sep 2023",
    caseType: CaseType.pd,
    ccReferred: true,
    openingDPD: "10",
    currentDPD: "20",
    riskRatingColor: AllocatedAccountsUtils.getRiskType(
            AllocatedAccountsConstants.kVeryLowRisk)
        .riskTypeColor,
    riskRatingText: AllocatedAccountsUtils.getRiskType(
            AllocatedAccountsConstants.kVeryLowRisk)
        .riskTypeText,
    allocatedUser: true);

final receiptNumberResponse =
    json.decode('''{"status":"success","data":{"message":"success"}}''');

final recordPtpIdComponnet =
    json.decode('''{"status":"success","data":{"message":"success"}}''');

HttpResponse<CollectPaymentResponseModel> submitCollectPaymentSuccessRes =
    HttpResponse(
  CollectPaymentResponseModel.fromJson(collectPaymentSubmitResponse),
  Response(requestOptions: RequestOptions()),
);

HttpResponse<CollectPaymentResponseModel> submitCollectPaymentFailureRes =
    HttpResponse(
  CollectPaymentResponseModel.fromJson(collectPaymentSubmitResponseFailure),
  Response(requestOptions: RequestOptions()),
);

class MockCollectPaymentApi extends Mock implements CollectPaymentApi {
  @override
  Future<HttpResponse<CollectPaymentResponseModel>> submitPayment(
      {required int? idempotencyId,
      required Map<String, dynamic> requestValues}) async {
    return submitCollectPaymentSuccessRes;
  }
}

class MockCollectPaymentApiFailue extends Mock implements CollectPaymentApi {
  @override
  Future<HttpResponse<CollectPaymentResponseModel>> submitPayment(
      {required int? idempotencyId,
      required Map<String, dynamic> requestValues}) async {
    return submitCollectPaymentFailureRes;
  }
}

CollectPaymentFieldChangeEvent getCollectionFieldChangeEvent(
    CollectPaymentEnum collectPaymentEnum) {
  return CollectPaymentFieldChangeEvent(
      selectField: collectPaymentEnum,
      selectedContactNumberIndex: 0,
      selectedFieldValue: "1234566789",
      denominationList: [
        DenominationEntity("500", 1, 500)
      ],
      transactionList: [
        TransactionTypeData(
            name: "Insurance", value: 200, selectedChildName: "MLS", code: 1),
        TransactionTypeData(
            name: "Cheque return charges", value: 3738, code: 1),
      ]);
}

RecordPtpEntity getRecordPtpBadDebtEntity(
    {required String type, required String accountType}) {
  return RecordPtpEntity(
    isAccountBadDebt: true,
    isAccountDisposalLoss: true,
    allocatedAccountEntity: AllocatedAccountEntity(
      accountName: "Balram",
      accountType: accountType,
      loanAccountNumber: "LOREM123456354",
      amount: "10000",
      dDate: "23 Sep 2023",
      caseType: CaseType.pd,
      ccReferred: true,
      openingDPD: "10",
      currentDPD: "20",
      totalOverdue: 200,
      contactNumberList: [
        ContactNumberEntity(
            id: 1,
            isUnverified: false,
            phoneNumber: "1234566789",
            type: kPrimaryNumber,
            isInvalidContactNumber: true)
      ],
      riskRatingColor: AllocatedAccountsUtils.getRiskType(
              AllocatedAccountsConstants.kVeryLowRisk)
          .riskTypeColor,
      riskRatingText: AllocatedAccountsUtils.getRiskType(
              AllocatedAccountsConstants.kVeryLowRisk)
          .riskTypeText,
    ),
    latitude: 13.0,
    longitude: 13.0,
    selectSubDispositionEntity: SubDispositionDataOfflineModelEntity(
        type, "", "", 0, false, false, false),
  );
}

RecordPtpEntity getRecordPtpEntity(
    {required String type, required String accountType}) {
  return RecordPtpEntity(
    allocatedAccountEntity: AllocatedAccountEntity(
      accountName: "Balram",
      accountType: accountType,
      loanAccountNumber: "LOREM123456354",
      amount: "10000",
      dDate: "23 Sep 2023",
      caseType: CaseType.pd,
      ccReferred: true,
      openingDPD: "10",
      currentDPD: "20",
      totalOverdue: 200,
      chequeReturnCharges: 120,
      contactNumberList: [
        ContactNumberEntity(
            id: 1,
            isUnverified: false,
            phoneNumber: "1234566789",
            type: kPrimaryNumber,
            isInvalidContactNumber: true)
      ],
      riskRatingColor: AllocatedAccountsUtils.getRiskType(
              AllocatedAccountsConstants.kVeryLowRisk)
          .riskTypeColor,
      riskRatingText: AllocatedAccountsUtils.getRiskType(
              AllocatedAccountsConstants.kVeryLowRisk)
          .riskTypeText,
    ),
    latitude: 13.0,
    longitude: 13.0,
    selectedPhoneIndex: 0,
    selectSubDispositionEntity: SubDispositionDataOfflineModelEntity(
        type, "", "", 0, false, false, false),
  );
}

class MockCollectPaymentBloc extends Mock implements CollectPaymentBloc {
  MockCollectPaymentBloc(
      {RecordPtpRepositoryManager? recordPtpMomRepository,
      PaymentRepositoryManager? paymentRepository});
}

class MockDio extends Mock implements Dio {}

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

class MockAllocatedAccountSyncDBSourceViewSoa extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class MockNetworkConnectivityInfo extends Mock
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

class MockAllocatedAccountsDbDataSourceImpl extends Mock
    implements AllocatedAccountsDbDataSourceImpl {}

class MockPTPMOMMasterDataRepositoryFailure extends Mock
    implements PTPMOMMasterDataRepository {
  @override
  Future<bool> updateReceiptNumbersAssigned({required String receiptNumber}) {
    return Future.value(false);
  }

  @override
  Future<Result<String>> getReceiptNumbers({String? accountType}) async {
    return Result.failure(ErrorResponse("", ["No Receipt Number Found"]));
  }
}

class MockPTPMOMMasterDataRepository extends Mock
    implements PTPMOMMasterDataRepository {
  @override
  Future<bool> updateReceiptNumbersAssigned({required String receiptNumber}) {
    return Future.value(true);
  }

  @override
  Future<Result<String>> getReceiptNumbers({String? accountType}) async {
    return Result.success("12345678");
  }
}

final idempotentIdResponseSuccess = json.decode('''
   {
     "status": "success",
      "data": {
        "idempotenetId": 123,
        "status": "unique id generated"
      }
   }
   ''');

final idempotentIdResponseFailure = json.decode('''
   {
     "status": "failure",
      "data": {
        "idempotenetId": "",
        "status": ""
      }
   }
   ''');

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

final recordPtpResponseSuccess = json.decode('''
   {
     "status": "success",
      "data": {
        "message": "ptp recorded successfully"
      }
   }
   ''');

HttpResponse<RecordPtpResponseModel> recordPtpSuccessResponse = HttpResponse(
  RecordPtpResponseModel.fromJson(recordPtpResponseSuccess),
  Response(requestOptions: RequestOptions()),
);

class MockSystemStatusManager extends Mock implements SystemStatusManager {
  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }

  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [];
  }
}

class MockAllocatedAccountSyncDBSourceImpl extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class MockRecordPtpApi extends Mock implements RecordPtpApi {
  @override
  Future<HttpResponse<RecordPtpIdempotentIdResponseModel>>
      createRecordPtpUniqueIdempotentId({required String? requestType}) async {
    return idempotentIdSuccessResponse;
  }

  @override
  Future<HttpResponse<RecordPtpResponseModel>> recordPtp(
      {required int idempotencyId,
      required Map<String, dynamic> requestValues}) async {
    return recordPtpSuccessResponse;
  }
}

class MockRecordPtpApiFailure extends Mock implements RecordPtpApi {
  @override
  Future<HttpResponse<RecordPtpIdempotentIdResponseModel>>
      createRecordPtpUniqueIdempotentId({required String? requestType}) async {
    return idempotentIdFailureResponse;
  }
}

class MockOutboundSyncEventDBSourceImpl extends Mock
    implements OutboundSyncEventDBSourceImpl {
  @override
  Future<bool> addCollectPayment({required CollectPaymentDB dbModel}) {
    return Future.value(true);
  }

  @override
  Future<bool> updateReceiptNoToAssigned({required String receiptNo}) {
    return Future.value(true);
  }
}

class MockFileHandler extends Mock implements FileHandler {
  @override
  final FileSystem fileSystem;

  MockFileHandler({required this.fileSystem});
}

class MockPaymentScreenActions extends Mock implements PaymentScreenActions {
  @override
  Future<void> openAccountDetailsScreen(BuildContext context,
      {required AllocatedAccountEntity allocatedAccountEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(accountDetailsScreen);
  }

  @override
  Future<void> openRaiseTicketScreen(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  Future<void> openRecordPtpScreen(BuildContext context,
      {bool? isSendPayment,
      bool? isCollectPayment,
      required AllocatedAccountEntity allocatedAccountEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }
}

class MockPTPMOMMasterDataApi extends Mock implements PTPMOMMasterDataApi {
  @override
  Future<ReceiptNumberResponseModel> getReceiptNumbers({String? accountType}) {
    final value = ReceiptNumberResponseModel.fromJson(receiptNumberResponse);
    return Future.value(value);
  }
}

class MockCloudUploadRepository extends Mock implements CloudUploadRepository {
  @override
  Future<Result> uploadMediaToS3(RecordPtpEntity recordPtpMomEntity) {
    return Future.value(Result.success(null));
  }
}

class MockIsolateOutboundSyncManager extends Mock
    implements IsolateOutboundSyncManager {
  @override
  void startOutboundSyncScheduler() {}
}
